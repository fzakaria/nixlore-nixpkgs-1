From: "Samuel Hierholzer (Adfinis AG)" <samuel.hierholzer@adfinis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] refactor: move mcfly to by-name
Date: Tue, 16 Jul 2024 09:05:03 +0000
Message-ID: <327602.patch.c0a9d48d1a0c@nixpkgs.nixlore.dev>
In-Reply-To: <327602@nixpkgs.nixlore.dev>
References: <327602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327602/commits/c0a9d48d1a0cc4b546d5f3cfe843e565276c46f6
X-GitHub-Login: Melkor333
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcfly/package.nix | 30 ++++++++++++++++++++++++++++++
 pkgs/tools/misc/mcfly/default.nix | 30 ------------------------------
 pkgs/top-level/all-packages.nix   |  2 --
 3 files changed, 30 insertions(+), 32 deletions(-)
 create mode 100644 pkgs/by-name/mc/mcfly/package.nix
 delete mode 100644 pkgs/tools/misc/mcfly/default.nix

diff --git a/pkgs/by-name/mc/mcfly/package.nix b/pkgs/by-name/mc/mcfly/package.nix
new file mode 100644
index 000000000000..ad5c707a966b
--- /dev/null
+++ b/pkgs/by-name/mc/mcfly/package.nix
@@ -0,0 +1,30 @@
+{ lib, rustPlatform, fetchFromGitHub }:
+
+rustPlatform.buildRustPackage rec {
+  pname = "mcfly";
+  version = "0.9.1";
+
+  src = fetchFromGitHub {
+    owner = "cantino";
+    repo = "mcfly";
+    rev = "v${version}";
+    hash = "sha256-XlAzQNZ4XREp+mmvASGWUnoX2na//lQCgve7OtNcHeE=";
+  };
+
+  postPatch = ''
+    substituteInPlace mcfly.bash --replace '$(command which mcfly)' '${placeholder "out"}/bin/mcfly'
+    substituteInPlace mcfly.zsh  --replace '$(command which mcfly)' '${placeholder "out"}/bin/mcfly'
+    substituteInPlace mcfly.fish --replace '(command which mcfly)'  '${placeholder "out"}/bin/mcfly'
+  '';
+
+  cargoHash = "sha256-k+CNsDz3qbCFD0jiiB++1uZJlSfThuCiQkaD6QYyfsY=";
+
+  meta = with lib; {
+    homepage = "https://github.com/cantino/mcfly";
+    description = "Upgraded ctrl-r where history results make sense for what you're working on right now";
+    changelog = "https://github.com/cantino/mcfly/raw/v${version}/CHANGELOG.txt";
+    license = licenses.mit;
+    maintainers = [ maintainers.melkor333 ];
+    mainProgram = "mcfly";
+  };
+}
diff --git a/pkgs/tools/misc/mcfly/default.nix b/pkgs/tools/misc/mcfly/default.nix
deleted file mode 100644
index ad5c707a966b..000000000000
--- a/pkgs/tools/misc/mcfly/default.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{ lib, rustPlatform, fetchFromGitHub }:
-
-rustPlatform.buildRustPackage rec {
-  pname = "mcfly";
-  version = "0.9.1";
-
-  src = fetchFromGitHub {
-    owner = "cantino";
-    repo = "mcfly";
-    rev = "v${version}";
-    hash = "sha256-XlAzQNZ4XREp+mmvASGWUnoX2na//lQCgve7OtNcHeE=";
-  };
-
-  postPatch = ''
-    substituteInPlace mcfly.bash --replace '$(command which mcfly)' '${placeholder "out"}/bin/mcfly'
-    substituteInPlace mcfly.zsh  --replace '$(command which mcfly)' '${placeholder "out"}/bin/mcfly'
-    substituteInPlace mcfly.fish --replace '(command which mcfly)'  '${placeholder "out"}/bin/mcfly'
-  '';
-
-  cargoHash = "sha256-k+CNsDz3qbCFD0jiiB++1uZJlSfThuCiQkaD6QYyfsY=";
-
-  meta = with lib; {
-    homepage = "https://github.com/cantino/mcfly";
-    description = "Upgraded ctrl-r where history results make sense for what you're working on right now";
-    changelog = "https://github.com/cantino/mcfly/raw/v${version}/CHANGELOG.txt";
-    license = licenses.mit;
-    maintainers = [ maintainers.melkor333 ];
-    mainProgram = "mcfly";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 24f03593ee5a..b09aa3ba46c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9704,8 +9704,6 @@ with pkgs;
 
   mautrix-whatsapp = callPackage ../servers/mautrix-whatsapp { };
 
-  mcfly = callPackage ../tools/misc/mcfly { };
-
   m2r = with python3Packages; toPythonApplication m2r;
 
   md2gemini = with python3.pkgs; toPythonApplication md2gemini;
