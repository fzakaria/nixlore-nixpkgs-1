From: "imrying" <philiprying@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] rename dfmt.nix to default.nix
Date: Sun, 29 Oct 2023 10:31:49 +0000
Message-ID: <264148.patch.8cb77fbc8814@nixpkgs.nixlore.dev>
In-Reply-To: <264148@nixpkgs.nixlore.dev>
References: <264148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264148/commits/8cb77fbc88140dd383288d4c616c6ef6da3ea2fd
X-GitHub-Login: imrying
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/dlang-dfmt/default.nix         | 32 ++++++++++++++++++-
 .../tools/misc/dlang-dfmt/dfmt.nix            | 32 -------------------
 2 files changed, 31 insertions(+), 33 deletions(-)
 delete mode 100644 pkgs/development/tools/misc/dlang-dfmt/dfmt.nix

diff --git a/pkgs/development/tools/misc/dlang-dfmt/default.nix b/pkgs/development/tools/misc/dlang-dfmt/default.nix
index bc65a12a4fd8..c330925d8907 100644
--- a/pkgs/development/tools/misc/dlang-dfmt/default.nix
+++ b/pkgs/development/tools/misc/dlang-dfmt/default.nix
@@ -1,2 +1,32 @@
-{ pkgs ? import <nixpkgs> { } }: pkgs.callPackage ./dfmt.nix { }
+{ pkgs, dcompiler ? pkgs.ldc, fetchFromGitHub }:
+with (import ./mkDub.nix { inherit pkgs dcompiler; });
+mkDubDerivation {
+  src = fetchFromGitHub {
+    owner = "dlang-community";
+    repo = "dfmt";
+    rev = "v0.15.0";
+    hash = "sha256-JC/6XZxMT/2JY14SkrTBntlO5gPhteZN+k112DKrCIc=";
+  };
+  buildInputs = [ pkgs.makeWrapper pkgs.cacert pkgs.nix-prefetch-git ];
+  postFixup = ''
+    wrapProgram $out/bin/dfmt --prefix PATH : ${pkgs.nix-prefetch-git}/bin
+  '';
+  deps = [{
+    fetch = {
+      type = "git";
+      url = "https://github.com/dlang-community/libdparse.git";
+      rev = "v0.23.2";
+      sha256 = "0051pl8g7wwcgyqzs8yi0yq366mmiqv423hblaml4x0bq5q6ny5g";
+      fetchSubmodules = false;
+      date = "2023-07-05T20:33:47+02:00";
+      deepClone = false;
+      leaveDotGit = false;
+      path = "/nix/store/i8ysxxib53kknswghdin9k59xk6r24x4-libdparse";
+    };
+  }];
 
+  meta = with pkgs.lib; {
+    homepage = "https://github.com/dlang-community/dfmt";
+  };
+
+}
diff --git a/pkgs/development/tools/misc/dlang-dfmt/dfmt.nix b/pkgs/development/tools/misc/dlang-dfmt/dfmt.nix
deleted file mode 100644
index c330925d8907..000000000000
--- a/pkgs/development/tools/misc/dlang-dfmt/dfmt.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{ pkgs, dcompiler ? pkgs.ldc, fetchFromGitHub }:
-with (import ./mkDub.nix { inherit pkgs dcompiler; });
-mkDubDerivation {
-  src = fetchFromGitHub {
-    owner = "dlang-community";
-    repo = "dfmt";
-    rev = "v0.15.0";
-    hash = "sha256-JC/6XZxMT/2JY14SkrTBntlO5gPhteZN+k112DKrCIc=";
-  };
-  buildInputs = [ pkgs.makeWrapper pkgs.cacert pkgs.nix-prefetch-git ];
-  postFixup = ''
-    wrapProgram $out/bin/dfmt --prefix PATH : ${pkgs.nix-prefetch-git}/bin
-  '';
-  deps = [{
-    fetch = {
-      type = "git";
-      url = "https://github.com/dlang-community/libdparse.git";
-      rev = "v0.23.2";
-      sha256 = "0051pl8g7wwcgyqzs8yi0yq366mmiqv423hblaml4x0bq5q6ny5g";
-      fetchSubmodules = false;
-      date = "2023-07-05T20:33:47+02:00";
-      deepClone = false;
-      leaveDotGit = false;
-      path = "/nix/store/i8ysxxib53kknswghdin9k59xk6r24x4-libdparse";
-    };
-  }];
-
-  meta = with pkgs.lib; {
-    homepage = "https://github.com/dlang-community/dfmt";
-  };
-
-}
