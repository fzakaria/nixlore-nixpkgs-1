From: "Daylin Morgan" <me@dayl.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nimble: 0.16.0 -> 0.18.0
Date: Wed, 19 Mar 2025 18:19:46 +0000
Message-ID: <391348.patch.9f76c3f79ed1@nixpkgs.nixlore.dev>
In-Reply-To: <391348@nixpkgs.nixlore.dev>
References: <391348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391348/commits/9f76c3f79ed1c689bc86bd610eefd3192a3fcb98
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nimble/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nimble/package.nix b/pkgs/by-name/ni/nimble/package.nix
index c5ea0e9dc59b..6ae6fa28fde7 100644
--- a/pkgs/by-name/ni/nimble/package.nix
+++ b/pkgs/by-name/ni/nimble/package.nix
@@ -5,18 +5,20 @@
   nim,
   openssl,
   makeWrapper,
+
+  nix-update-script,
 }:
 
 buildNimPackage (
   final: prev: {
     pname = "nimble";
-    version = "0.16.4";
+    version = "0.18.0";
 
     src = fetchFromGitHub {
       owner = "nim-lang";
       repo = "nimble";
       rev = "v${final.version}";
-      hash = "sha256-ASodRov4rO/IhjQRRdqVnLWMG1voXWM9F6R6VJd9qkM=";
+      hash = "sha256-HFuJiozRsRlVIXIv+vRjsfosrBlWfnUYtep27Fy/PPA=";
       fetchSubmodules = true;
     };
 
@@ -32,6 +34,8 @@ buildNimPackage (
         --suffix PATH : ${lib.makeBinPath [ nim ]}
     '';
 
+    passthru.updateScript = nix-update-script { };
+
     meta = {
       description = "Package manager for the Nim programming language";
       homepage = "https://github.com/nim-lang/nimble";
