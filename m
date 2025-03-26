From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bustle: 0.10.0 -> 0.11.0
Date: Wed, 26 Mar 2025 09:08:07 +0000
Message-ID: <393338.patch.b7997756379d@nixpkgs.nixlore.dev>
In-Reply-To: <393338@nixpkgs.nixlore.dev>
References: <393338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393338/commits/b7997756379d2f61ae82058835f8ad7092ae6824
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bustle/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/bu/bustle/package.nix b/pkgs/by-name/bu/bustle/package.nix
index 95fc7553949b..789299bd6aff 100644
--- a/pkgs/by-name/bu/bustle/package.nix
+++ b/pkgs/by-name/bu/bustle/package.nix
@@ -11,29 +11,27 @@
   rustPlatform,
   rustc,
   wrapGAppsHook4,
-  darwin,
   gettext,
   glib,
   gtk4,
   libadwaita,
-  libiconv,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bustle";
-  version = "0.10.0";
+  version = "0.11.0";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
     owner = "World";
     repo = "bustle";
-    rev = finalAttrs.version;
-    hash = "sha256-5ZZiRD64OOMtTNxI0uvilGM22rsJv7vU3yPDY8ROrxU=";
+    tag = finalAttrs.version;
+    hash = "sha256-aO7f5xLRuIGVAp+TVveFXtWx/rl/jqbmXNd6zN9dZZw=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-XCKKzgSqTGF9WoaYnNtXB7e8BvtElmAfKH6s/7h8cGs=";
+    hash = "sha256-cofqxgSyj24wVhzImYs/gsWGjQpzOjaf49RdtYgsrbo=";
   };
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
@@ -66,11 +64,13 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Graphical D-Bus message analyser and profiler";
     homepage = "https://gitlab.gnome.org/World/bustle";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [
-      jtojnar
-      aleksana
-    ];
+    maintainers =
+      with lib.maintainers;
+      [
+        jtojnar
+      ]
+      ++ lib.teams.gnome-circle.members;
     mainProgram = "bustle";
-    platforms = lib.platforms.all;
+    platforms = lib.platforms.unix;
   };
 })
