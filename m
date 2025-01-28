From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] eludris: move to by-name
Date: Tue, 28 Jan 2025 12:11:45 +0000
Message-ID: <377542.patch.0141c8403951@nixpkgs.nixlore.dev>
In-Reply-To: <377542@nixpkgs.nixlore.dev>
References: <377542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377542/commits/0141c8403951cbe4da6523898c69dd8964a997f3
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/eludris/package.nix | 34 +++++++++++++++++++++++++++++
 pkgs/tools/misc/eludris/default.nix | 34 -----------------------------
 pkgs/top-level/all-packages.nix     |  2 --
 3 files changed, 34 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/el/eludris/package.nix
 delete mode 100644 pkgs/tools/misc/eludris/default.nix

diff --git a/pkgs/by-name/el/eludris/package.nix b/pkgs/by-name/el/eludris/package.nix
new file mode 100644
index 000000000000..19def0a87cbe
--- /dev/null
+++ b/pkgs/by-name/el/eludris/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  rustPlatform,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage rec {
+  pname = "eludris";
+  version = "0.3.3";
+
+  src = fetchFromGitHub {
+    owner = "eludris";
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-TVYgimkGUSITB3IaMlMd10PWomqyJRvONvJwiW85U4M=";
+  };
+
+  cargoHash = "sha256-5B9D19jFh5+eNTjiho22CFsn51nmwLry08zSDWvs1OU=";
+
+  cargoBuildFlags = [ "-p eludris" ];
+  cargoTestFlags = [ "-p eludris" ];
+  buildInputs = [ openssl ];
+  nativeBuildInputs = [ pkg-config ];
+
+  meta = with lib; {
+    description = "Simple CLI to help you with setting up and managing your Eludris instance";
+    mainProgram = "eludris";
+    homepage = "https://github.com/eludris/eludris/tree/main/cli";
+    license = licenses.mit;
+    maintainers = with maintainers; [ ooliver1 ];
+  };
+}
diff --git a/pkgs/tools/misc/eludris/default.nix b/pkgs/tools/misc/eludris/default.nix
deleted file mode 100644
index 19def0a87cbe..000000000000
--- a/pkgs/tools/misc/eludris/default.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  rustPlatform,
-  openssl,
-  pkg-config,
-}:
-
-rustPlatform.buildRustPackage rec {
-  pname = "eludris";
-  version = "0.3.3";
-
-  src = fetchFromGitHub {
-    owner = "eludris";
-    repo = pname;
-    rev = "v${version}";
-    hash = "sha256-TVYgimkGUSITB3IaMlMd10PWomqyJRvONvJwiW85U4M=";
-  };
-
-  cargoHash = "sha256-5B9D19jFh5+eNTjiho22CFsn51nmwLry08zSDWvs1OU=";
-
-  cargoBuildFlags = [ "-p eludris" ];
-  cargoTestFlags = [ "-p eludris" ];
-  buildInputs = [ openssl ];
-  nativeBuildInputs = [ pkg-config ];
-
-  meta = with lib; {
-    description = "Simple CLI to help you with setting up and managing your Eludris instance";
-    mainProgram = "eludris";
-    homepage = "https://github.com/eludris/eludris/tree/main/cli";
-    license = licenses.mit;
-    maintainers = with maintainers; [ ooliver1 ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7317c512e796..8fc4e9e35310 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -325,8 +325,6 @@ with pkgs;
     catch2 = catch2_3;
   };
 
-  eludris = callPackage ../tools/misc/eludris { };
-
   enochecker-test = with python3Packages; callPackage ../development/tools/enochecker-test { };
 
   inherit (gridlock) nyarr;
