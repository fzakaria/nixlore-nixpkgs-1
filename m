From: "awwpotato" <awwpotato@voidq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cliscord: migrate to by-name
Date: Fri, 18 Apr 2025 04:15:34 +0000
Message-ID: <399643.patch.1c89974d74b0@nixpkgs.nixlore.dev>
In-Reply-To: <399643@nixpkgs.nixlore.dev>
References: <399643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399643/commits/1c89974d74b0b499630625383a44767552484ead
X-GitHub-Login: 0xda157
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliscord/package.nix | 33 ++++++++++++++++++++++++++++
 pkgs/misc/cliscord/default.nix       | 33 ----------------------------
 pkgs/top-level/all-packages.nix      |  2 --
 3 files changed, 33 insertions(+), 35 deletions(-)
 create mode 100644 pkgs/by-name/cl/cliscord/package.nix
 delete mode 100644 pkgs/misc/cliscord/default.nix

diff --git a/pkgs/by-name/cl/cliscord/package.nix b/pkgs/by-name/cl/cliscord/package.nix
new file mode 100644
index 000000000000..41f2f38e74ee
--- /dev/null
+++ b/pkgs/by-name/cl/cliscord/package.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  openssl,
+  pkg-config,
+}:
+
+rustPlatform.buildRustPackage {
+  pname = "cliscord";
+  version = "0-unstable-2022-10-07";
+
+  src = fetchFromGitHub {
+    owner = "somebody1234";
+    repo = "cliscord";
+    rev = "d62317d55c07ece8c9d042dcd74b62e58c9bfaeb";
+    hash = "sha256-dmR49yyErahOUxR9pGW1oYy8Wq5SWOprK317u+JPBv4=";
+  };
+
+  buildInputs = [ openssl ];
+
+  nativeBuildInputs = [ pkg-config ];
+
+  cargoHash = "sha256-bJA+vqbhXeygIAg9HWom3xSuPpJgJY5FLb8UMBjrh7U=";
+
+  meta = {
+    description = "Simple command-line tool to send text and files to discord";
+    homepage = "https://github.com/somebody1234/cliscord";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ lom ];
+    mainProgram = "cliscord";
+  };
+}
diff --git a/pkgs/misc/cliscord/default.nix b/pkgs/misc/cliscord/default.nix
deleted file mode 100644
index 41f2f38e74ee..000000000000
--- a/pkgs/misc/cliscord/default.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  rustPlatform,
-  fetchFromGitHub,
-  openssl,
-  pkg-config,
-}:
-
-rustPlatform.buildRustPackage {
-  pname = "cliscord";
-  version = "0-unstable-2022-10-07";
-
-  src = fetchFromGitHub {
-    owner = "somebody1234";
-    repo = "cliscord";
-    rev = "d62317d55c07ece8c9d042dcd74b62e58c9bfaeb";
-    hash = "sha256-dmR49yyErahOUxR9pGW1oYy8Wq5SWOprK317u+JPBv4=";
-  };
-
-  buildInputs = [ openssl ];
-
-  nativeBuildInputs = [ pkg-config ];
-
-  cargoHash = "sha256-bJA+vqbhXeygIAg9HWom3xSuPpJgJY5FLb8UMBjrh7U=";
-
-  meta = {
-    description = "Simple command-line tool to send text and files to discord";
-    homepage = "https://github.com/somebody1234/cliscord";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lom ];
-    mainProgram = "cliscord";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 385cd3a03903..2f5ebe9966ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7292,8 +7292,6 @@ with pkgs;
     jdk = graalvmPackages.graalvm-ce;
   };
 
-  cliscord = callPackage ../misc/cliscord { };
-
   clojupyter = callPackage ../applications/editors/jupyter-kernels/clojupyter {
     jre = jre8;
   };
