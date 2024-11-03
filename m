From: =?utf-8?q?F=C3=A9lix_Dorn?= <git@felixdorn.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] package-version-server: init at 0.0.7
Date: Sun, 03 Nov 2024 23:01:59 +0000
Message-ID: <353527.patch.4c70d33f9785@nixpkgs.nixlore.dev>
In-Reply-To: <353527@nixpkgs.nixlore.dev>
References: <353527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353527/commits/4c70d33f97857f02a39c6055ad7aed8f3cd31b9b
X-GitHub-Login: felixdorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  6 +++
 .../pa/package-version-server/package.nix     | 40 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/by-name/pa/package-version-server/package.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8c1b474b231b..58f4f6958dac 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7065,6 +7065,12 @@
     name = "Felix Albrigtsen";
     matrix = "@felixalb:feal.no";
   };
+  felixdorn = {
+    name = "Félix";
+    matrix = "@d:xfe.li";
+    github = "felixdorn";
+    githubId = 55788595;
+  };
   felixscheinost = {
     name = "Felix Scheinost";
     email = "felix.scheinost@posteo.de";
diff --git a/pkgs/by-name/pa/package-version-server/package.nix b/pkgs/by-name/pa/package-version-server/package.nix
new file mode 100644
index 000000000000..575cb7af1f20
--- /dev/null
+++ b/pkgs/by-name/pa/package-version-server/package.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  openssl,
+  nix-update-script,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "package-version-server";
+  version = "0.0.7";
+
+  src = fetchFromGitHub {
+    owner = "zed-industries";
+    repo = "package-version-server";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-/YyJ8+tKrNKVrN+F/oHgtExBBRatIIOvWr9mAyTHA3E=";
+  };
+
+  cargoHash = "sha256-aO6d7NcWZtLMH2/2jcsD8vpDO+C2exMwxrLVFH3bsP0=";
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [ openssl ];
+
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
+  doCheck = lib.versionAtLeast version "0.0.8";
+
+  meta = {
+    description = "Language server that handles hover information in package.json files";
+    homepage = "https://github.com/zed-industries/package-version-server/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ felixdorn ];
+    mainProgram = "package-version-server";
+  };
+}
