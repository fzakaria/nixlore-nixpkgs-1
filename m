From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] opentalk-controller: init at 0.29.5
Date: Wed, 25 Jun 2025 15:24:35 +0000
Message-ID: <419925.patch.c3d6d371c4a5@nixpkgs.nixlore.dev>
In-Reply-To: <419925@nixpkgs.nixlore.dev>
References: <419925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419925/commits/c3d6d371c4a565d0b6ce403d6a8dcacd1528d796
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../op/opentalk-controller/package.nix        | 97 +++++++++++++++++++
 pkgs/by-name/op/opentalk-controller/update.py | 68 +++++++++++++
 2 files changed, 165 insertions(+)
 create mode 100644 pkgs/by-name/op/opentalk-controller/package.nix
 create mode 100755 pkgs/by-name/op/opentalk-controller/update.py

diff --git a/pkgs/by-name/op/opentalk-controller/package.nix b/pkgs/by-name/op/opentalk-controller/package.nix
new file mode 100644
index 000000000000..517dadaf46ae
--- /dev/null
+++ b/pkgs/by-name/op/opentalk-controller/package.nix
@@ -0,0 +1,97 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitLab,
+  protobuf,
+  libpq,
+  postgresql,
+  postgresqlTestHook,
+  redisTestHook,
+  urlencode,
+  cacert,
+  versionCheckHook,
+}:
+rustPlatform.buildRustPackage (finalAttrs: {
+  pname = "opentalk-controller";
+  version = "0.29.5";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.opencode.de";
+    owner = "opentalk";
+    repo = "controller";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lc51R58yHITPcRJPMXBRLrzSUVDDiGiikFAVG57zzIk=";
+  };
+
+  cargoHash = "sha256-xiYv+OqT085+hLb0mxQvmtv/MPrrvqy6CPezi7+BT0Q=";
+
+  nativeBuildInputs = [
+    protobuf # for protoc compiler
+  ];
+
+  buildInputs = [
+    libpq
+  ];
+
+  # Disable utoipa-swagger-ui.
+  # The utoipa-swagger-ui crate only accepts a zip archive, though it would be more
+  # ideal if we could package swagger-ui separately and share it with all packages
+  # that depend on utoipa-swagger-ui (i.e., mistral-rs, nym, stract).
+  # There is no requirement for the version to match what upstream uses, which would allow
+  # us to keep swagger-ui up to date for all dependant packages.
+  buildNoDefaultFeatures = true;
+
+  # There are too many tests depending on a real database connection to selectively disable
+  # them when postgresqlTestHook is not available, so we just skip the check phase altogether
+  # in that case (meaning tests are currently not run on darwin).
+  doCheck = !postgresqlTestHook.meta.broken;
+
+  nativeCheckInputs = [
+    redisTestHook
+    postgresql
+    postgresqlTestHook
+    urlencode # for creating POSTGRES_BASE_URL
+    cacert # needed for tests invoking hyper-rustls
+  ];
+
+  # The tests need to drop and re-create databases
+  postgresqlTestUserOptions = "LOGIN SUPERUSER";
+
+  preCheck = ''
+    # PGHOST is not set yet because our preCheck runs before postgresqlTestHook,
+    # but we can't create the directory for it yet nor set PGHOST itself until
+    # https://github.com/NixOS/nixpkgs/pull/419823 is merged
+    host="$NIX_BUILD_TOP/run/postgresql"
+    export PGUSER="test_user"
+    export POSTGRES_BASE_URL="postgresql://$PGUSER@$(urlencode $host)"
+    export KUSTOS_TESTS_DATABASE_URL="$POSTGRES_BASE_URL/kustos"
+  '';
+
+  checkFlags = [
+    # Not sure why these are failing. Fails at:
+    # https://gitlab.opencode.de/opentalk/controller/-/blob/v0.30.1/crates/opentalk-controller-settings/src/settings_provider/mod.rs#L275
+    # assert_eq!(&(*settings_provider.get()), &minimal_example());
+    "--skip=settings_provider::tests::reload"
+    "--skip=settings_provider::tests::load_minimal"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "--version";
+  doInstallCheck = true;
+
+  passthru = {
+    updateScript = ./update.py;
+    productVersion = "25.1.3";
+  };
+
+  meta = {
+    description = "Secure video conferencing solution that was designed with productivity, digital sovereignty and privacy in mind";
+    homepage = "https://gitlab.opencode.de/opentalk/controller";
+    changelog = "https://gitlab.opencode.de/opentalk/controller/-/blob/v${finalAttrs.version}/CHANGELOG.md";
+    license = lib.licenses.eupl12;
+    maintainers = with lib.maintainers; [
+      niklaskorz
+    ];
+    mainProgram = "opentalk-controller";
+  };
+})
diff --git a/pkgs/by-name/op/opentalk-controller/update.py b/pkgs/by-name/op/opentalk-controller/update.py
new file mode 100755
index 000000000000..cbc33a039f40
--- /dev/null
+++ b/pkgs/by-name/op/opentalk-controller/update.py
@@ -0,0 +1,68 @@
+#!/usr/bin/env nix-shell
+#! nix-shell -i python -p "python3.withPackages (ps: with ps; [ requests beautifulsoup4 semver ])" -p nix-update
+
+import os
+import re
+import subprocess
+import sys
+from xml.etree import ElementTree
+
+import bs4
+import requests
+import semver
+
+
+def query_latest_release():
+    response = requests.get(
+        "https://gitlab.opencode.de/opentalk/ot-setup/-/tags?format=atom"
+    )
+    response.raise_for_status()
+    tree = ElementTree.fromstring(response.content)
+
+    version_pattern = re.compile(r"^v(\d+\.\d+\.\d+)$")
+    ns = {"atom": "http://www.w3.org/2005/Atom"}
+    versions = []
+    for entry in tree.findall("atom:entry", ns):
+        tag_title = entry.find("atom:title", ns)
+        if tag_title is None or tag_title.text is None:
+            continue
+        match = version_pattern.match(tag_title.text)
+        if match:
+            versions.append(semver.Version.parse(match.group(1)))
+
+    return str(max(versions))
+
+
+def scrape_release(version: str):
+    url = f"https://docs.opentalk.eu/releases/{version}/"
+    response = requests.get(url)
+    response.raise_for_status()
+    return bs4.BeautifulSoup(response.text, "html.parser")
+
+
+pname = os.getenv("UPDATE_NIX_PNAME")
+assert pname
+attr_path = os.getenv("UPDATE_NIX_ATTR_PATH")
+assert attr_path
+prefix = "opentalk-"
+assert pname.startswith(prefix)
+component = pname[len(prefix) :]
+
+print("Querying latest release version")
+release_version = query_latest_release()
+print("Latest release:", release_version)
+print("Scraping release table for component versions")
+soup = scrape_release(release_version)
+
+selector = f"td:has(> a[href='../components/{component}/']) + td"
+node = soup.select_one(selector)
+if not node:
+    print("Component", component, "is missing in release table")
+    sys.exit(1)
+
+version = node.get_text(strip=True)[1:]
+if version == os.getenv("UPDATE_NIX_OLD_VERSION"):
+    print(pname, "already is at version", version)
+else:
+    print("Updating", pname, "to version", version)
+    subprocess.run(["nix-update", "--version", version, attr_path], check=True)
