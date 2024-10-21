From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tabby: versionCheckHook
Date: Mon, 21 Oct 2024 19:50:53 +0000
Message-ID: <350323.patch.6896e06ebf28@nixpkgs.nixlore.dev>
In-Reply-To: <350323@nixpkgs.nixlore.dev>
References: <350323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350323/commits/6896e06ebf28cba6d0761f7bae136468da3cb0db
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tabby/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/ta/tabby/package.nix b/pkgs/by-name/ta/tabby/package.nix
index c612e1ce345d..03179482b4d8 100644
--- a/pkgs/by-name/ta/tabby/package.nix
+++ b/pkgs/by-name/ta/tabby/package.nix
@@ -23,6 +23,7 @@
 
   # one of [ null "cpu" "rocm" "cuda" "metal" ];
   acceleration ? null,
+  versionCheckHook,
 }:
 
 let
@@ -167,6 +168,12 @@ rustPlatform.buildRustPackage {
       "cuda"
     ];
 
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgramArg = [ "--version" ];
+  doInstallCheck = true;
+
   nativeBuildInputs =
     [
       git
