From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] gjs: mark unsupported on static
Date: Sun, 09 Feb 2025 10:52:55 +0000
Message-ID: <380595.patch.f8042f9beed0@nixpkgs.nixlore.dev>
In-Reply-To: <380595@nixpkgs.nixlore.dev>
References: <380595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380595/commits/f8042f9beed09096640b0c381a07ef865592bdd4
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gj/gjs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gj/gjs/package.nix b/pkgs/by-name/gj/gjs/package.nix
index 55342995339d..367396d89431 100644
--- a/pkgs/by-name/gj/gjs/package.nix
+++ b/pkgs/by-name/gj/gjs/package.nix
@@ -166,6 +166,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.lgpl2Plus;
     mainProgram = "gjs";
     maintainers = teams.gnome.members;
-    platforms = platforms.unix;
+    inherit (gobject-introspection.meta) platforms badPlatforms;
   };
 })
