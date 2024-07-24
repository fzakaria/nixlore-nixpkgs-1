From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] resources: add updateScript
Date: Wed, 24 Jul 2024 07:25:14 +0000
Message-ID: <329594.patch.c6baa3fbaff8@nixpkgs.nixlore.dev>
In-Reply-To: <329594@nixpkgs.nixlore.dev>
References: <329594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329594/commits/c6baa3fbaff841351ce081ded4e27e0044fb9e9a
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/resources/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/re/resources/package.nix b/pkgs/by-name/re/resources/package.nix
index 83489bae2058..cf710d62fdf3 100644
--- a/pkgs/by-name/re/resources/package.nix
+++ b/pkgs/by-name/re/resources/package.nix
@@ -15,6 +15,7 @@
 , libadwaita
 , dmidecode
 , util-linux
+, nix-update-script
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -65,6 +66,10 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.mesonOption "profile" "default")
   ];
 
+  passthru = {
+    updateScript = nix-update-script { };
+  };
+
   meta = {
     changelog = "https://github.com/nokyan/resources/releases/tag/${finalAttrs.version}";
     description = "Monitor your system resources and processes";
