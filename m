From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] fbthrift: add update script
Date: Tue, 19 Nov 2024 15:14:46 +0000
Message-ID: <357299.patch.1c28dbccc8d5@nixpkgs.nixlore.dev>
In-Reply-To: <357299@nixpkgs.nixlore.dev>
References: <357299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357299/commits/1c28dbccc8d5372a6fa6f26b68c1ea139eeb3c69
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 814fc8dcf101a837ea262631438075abcf4d575c)
---
 pkgs/by-name/fb/fbthrift/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fb/fbthrift/package.nix b/pkgs/by-name/fb/fbthrift/package.nix
index bbebf9b1c207..c8e3360efcbd 100644
--- a/pkgs/by-name/fb/fbthrift/package.nix
+++ b/pkgs/by-name/fb/fbthrift/package.nix
@@ -22,6 +22,7 @@
 
   mvfst,
 
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -109,6 +110,8 @@ stdenv.mkDerivation (finalAttrs: {
     )
   '';
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Facebook's branch of Apache Thrift";
     mainProgram = "thrift1";
