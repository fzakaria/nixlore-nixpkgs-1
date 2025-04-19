From: "Aidan Gauland" <aidalgol@fastmail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] gogdl: migrate to pkgs/by-name
Date: Sat, 19 Apr 2025 21:58:43 +0000
Message-ID: <400187.patch.6acbb602567f@nixpkgs.nixlore.dev>
In-Reply-To: <400187@nixpkgs.nixlore.dev>
References: <400187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400187/commits/6acbb602567f31bc88f61915d203b49ee125054b
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gogdl/package.nix | 64 +++++++++++++++++++++++++++++
 pkgs/games/gogdl/default.nix      | 67 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 -
 3 files changed, 64 insertions(+), 69 deletions(-)
 create mode 100644 pkgs/by-name/go/gogdl/package.nix
 delete mode 100644 pkgs/games/gogdl/default.nix

diff --git a/pkgs/by-name/go/gogdl/package.nix b/pkgs/by-name/go/gogdl/package.nix
new file mode 100644
index 000000000000..267a40076442
--- /dev/null
+++ b/pkgs/by-name/go/gogdl/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  writeScript,
+  python3Packages,
+  fetchFromGitHub,
+  cacert,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "gogdl";
+  version = "1.1.2";
+  format = "pyproject";
+
+  src = fetchFromGitHub {
+    owner = "Heroic-Games-Launcher";
+    repo = "heroic-gogdl";
+    rev = "1ff09820915f855ea764c6e49ea2def63e86b3bb";
+    hash = "sha256-pK6JeTJeBq9qVfflNSYs3s4HuD0Kz6k9DDUVHL81FV0=";
+  };
+
+  disabled = python3Packages.pythonOlder "3.8";
+
+  propagatedBuildInputs = with python3Packages; [
+    setuptools
+    requests
+  ];
+
+  pythonImportsCheck = [ "gogdl" ];
+
+  meta = with lib; {
+    description = "GOG Downloading module for Heroic Games Launcher";
+    mainProgram = "gogdl";
+    homepage = "https://github.com/Heroic-Games-Launcher/heroic-gogdl";
+    license = with licenses; [ gpl3 ];
+    maintainers = with maintainers; [ aidalgol ];
+  };
+
+  # Upstream no longer create git tags when bumping the version, so we have to
+  # extract it from the source code on the main branch.
+  passthru.updateScript = writeScript "gogdl-update-script" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p curl gnused jq common-updater-scripts
+    set -eou pipefail;
+
+    owner=Heroic-Games-Launcher
+    repo=heroic-gogdl
+    path='gogdl/__init__.py'
+
+    version=$(
+      curl --cacert "${cacert}/etc/ssl/certs/ca-bundle.crt" \
+      https://raw.githubusercontent.com/$owner/$repo/main/$path |
+      sed -n 's/^\s*version\s*=\s*"\([0-9]\.[0-9]\.[0-9]\)"\s*$/\1/p')
+
+    commit=$(curl --cacert "${cacert}/etc/ssl/certs/ca-bundle.crt" \
+      https://api.github.com/repos/$owner/$repo/commits?path=$path |
+      jq -r '.[0].sha')
+
+    update-source-version \
+      ${pname} \
+      "$version" \
+      --file=./pkgs/games/gogdl/default.nix \
+      --rev=$commit
+  '';
+}
diff --git a/pkgs/games/gogdl/default.nix b/pkgs/games/gogdl/default.nix
deleted file mode 100644
index 08161f7f3c1f..000000000000
--- a/pkgs/games/gogdl/default.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  writeScript,
-  buildPythonApplication,
-  fetchFromGitHub,
-  pythonOlder,
-  setuptools,
-  requests,
-  cacert,
-}:
-
-buildPythonApplication rec {
-  pname = "gogdl";
-  version = "1.1.2";
-  format = "pyproject";
-
-  src = fetchFromGitHub {
-    owner = "Heroic-Games-Launcher";
-    repo = "heroic-gogdl";
-    rev = "1ff09820915f855ea764c6e49ea2def63e86b3bb";
-    hash = "sha256-pK6JeTJeBq9qVfflNSYs3s4HuD0Kz6k9DDUVHL81FV0=";
-  };
-
-  disabled = pythonOlder "3.8";
-
-  propagatedBuildInputs = [
-    setuptools
-    requests
-  ];
-
-  pythonImportsCheck = [ "gogdl" ];
-
-  meta = with lib; {
-    description = "GOG Downloading module for Heroic Games Launcher";
-    mainProgram = "gogdl";
-    homepage = "https://github.com/Heroic-Games-Launcher/heroic-gogdl";
-    license = with licenses; [ gpl3 ];
-    maintainers = with maintainers; [ aidalgol ];
-  };
-
-  # Upstream no longer create git tags when bumping the version, so we have to
-  # extract it from the source code on the main branch.
-  passthru.updateScript = writeScript "gogdl-update-script" ''
-    #!/usr/bin/env nix-shell
-    #!nix-shell -i bash -p curl gnused jq common-updater-scripts
-    set -eou pipefail;
-
-    owner=Heroic-Games-Launcher
-    repo=heroic-gogdl
-    path='gogdl/__init__.py'
-
-    version=$(
-      curl --cacert "${cacert}/etc/ssl/certs/ca-bundle.crt" \
-      https://raw.githubusercontent.com/$owner/$repo/main/$path |
-      sed -n 's/^\s*version\s*=\s*"\([0-9]\.[0-9]\.[0-9]\)"\s*$/\1/p')
-
-    commit=$(curl --cacert "${cacert}/etc/ssl/certs/ca-bundle.crt" \
-      https://api.github.com/repos/$owner/$repo/commits?path=$path |
-      jq -r '.[0].sha')
-
-    update-source-version \
-      ${pname} \
-      "$version" \
-      --file=./pkgs/games/gogdl/default.nix \
-      --rev=$commit
-  '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1e90a4b4ccfe..8b87df10003c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17287,8 +17287,6 @@ with pkgs;
     libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
   };
 
-  gogdl = python3Packages.callPackage ../games/gogdl { };
-
   gscrabble = python3Packages.callPackage ../games/gscrabble { };
 
   gshogi = callPackage ../games/gshogi { };
