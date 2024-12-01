From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] quodlibet: Remove webkitgtk dependency
Date: Sun, 01 Dec 2024 23:59:57 +0000
Message-ID: <360908.patch.57eaa33dcdf4@nixpkgs.nixlore.dev>
In-Reply-To: <360908@nixpkgs.nixlore.dev>
References: <360908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360908/commits/57eaa33dcdf440d8a349af92856faff1100f8334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unused since 4.5.0:
https://github.com/quodlibet/quodlibet/commit/b973220cccc9f3cdb411e68f595d2c79bf4bf76a
---
 pkgs/applications/audio/quodlibet/default.nix | 2 --
 pkgs/top-level/all-packages.nix               | 2 +-
 2 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index d4d8b736acc2..ee2b4f8a842b 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -21,7 +21,6 @@
   libmodplug,
   librsvg,
   libsoup_3,
-  webkitgtk_4_0,
 
   # optional features
   withDbusPython ? false,
@@ -90,7 +89,6 @@ python3.pkgs.buildPythonApplication {
       libappindicator-gtk3
       libmodplug
       libsoup_3
-      webkitgtk_4_0
     ]
     ++ lib.optionals (withXineBackend) [ xine-lib ]
     ++ lib.optionals (withGstreamerBackend) (
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c8e419e1aa55..8c7e272bba8c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15413,7 +15413,7 @@ with pkgs;
   };
 
   quodlibet-full = quodlibet.override {
-    inherit gtksourceview webkitgtk_4_0;
+    inherit gtksourceview;
     kakasi = kakasi;
     keybinder3 = keybinder3;
     libappindicator-gtk3 = libappindicator-gtk3;
