From: "Yureka" <yureka@cyberchaos.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] museum: copy web-templates to output
Date: Sat, 24 May 2025 00:05:04 +0000
Message-ID: <410353.patch.9f781f41dfb3@nixpkgs.nixlore.dev>
In-Reply-To: <410353@nixpkgs.nixlore.dev>
References: <410353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410353/commits/9f781f41dfb3f81ddfeb8db814910e8ca490ad84
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes error: panic: html/template: pattern matches no files: `web-templates/*`
---
 pkgs/by-name/mu/museum/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
index 2b8a5862ea15..cf9efdfc0b45 100644
--- a/pkgs/by-name/mu/museum/package.nix
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -38,6 +38,7 @@ buildGoModule rec {
     cp -R configurations \
       migrations \
       mail-templates \
+      web-templates \
       $out/share/museum
   '';
 
