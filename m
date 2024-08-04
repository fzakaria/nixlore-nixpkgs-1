From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] acl: inherit platforms from attr
Date: Sun, 04 Aug 2024 09:39:43 +0000
Message-ID: <332197.patch.1f999200e934@nixpkgs.nixlore.dev>
In-Reply-To: <332197@nixpkgs.nixlore.dev>
References: <332197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332197/commits/1f999200e934323edb42c44ceb4dd86af896c00d
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

attr is a hard requirement, so platforms that attr doesn't support
won't be supported by acl either.
---
 pkgs/development/libraries/acl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/acl/default.nix b/pkgs/development/libraries/acl/default.nix
index 7d8a04a2f0a9..d4c1956914b9 100644
--- a/pkgs/development/libraries/acl/default.nix
+++ b/pkgs/development/libraries/acl/default.nix
@@ -24,9 +24,9 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with lib; {
+    inherit (attr.meta) platforms badPlatforms;
     homepage = "https://savannah.nongnu.org/projects/acl";
     description = "Library and tools for manipulating access control lists";
-    platforms = platforms.linux;
     license = licenses.gpl2Plus;
   };
 }
