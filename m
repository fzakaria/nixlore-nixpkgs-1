From: "Derry Tutt" <82726593+everypizza1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix Gajim GTK
Date: Sun, 02 Mar 2025 18:28:23 +0000
Message-ID: <386444.patch.d1af4541b717@nixpkgs.nixlore.dev>
In-Reply-To: <386444@nixpkgs.nixlore.dev>
References: <386444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386444/commits/d1af4541b7174502782552bc0f5016dd2efcff47
X-GitHub-Login: 88572
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/gajim/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/networking/instant-messengers/gajim/default.nix b/pkgs/applications/networking/instant-messengers/gajim/default.nix
index b770bdc34534..724fc353e77a 100644
--- a/pkgs/applications/networking/instant-messengers/gajim/default.nix
+++ b/pkgs/applications/networking/instant-messengers/gajim/default.nix
@@ -6,10 +6,10 @@
 
   # Native dependencies
   python3,
-  gtk3,
+  gtk4,
   gobject-introspection,
   adwaita-icon-theme,
-  gtksourceview4,
+  gtksourceview5,
   glib-networking,
 
   # Test dependencies
@@ -51,9 +51,9 @@ python3.pkgs.buildPythonApplication rec {
 
   buildInputs =
     [
-      gtk3
+      gtk4
       adwaita-icon-theme
-      gtksourceview4
+      gtksourceview5
       glib-networking
     ]
     ++ lib.optionals enableJingle [
