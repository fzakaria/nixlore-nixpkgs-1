From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] spaceFM: fix `gcc-14` build
Date: Sun, 12 Jan 2025 22:36:57 +0000
Message-ID: <373304.patch.fec76ff78817@nixpkgs.nixlore.dev>
In-Reply-To: <373304@nixpkgs.nixlore.dev>
References: <373304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373304/commits/fec76ff7881725053a8a0470db84f821579c2454
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

WIthout the change the build on` master` fails as: https://hydra.nixos.org/build/282732531

    exo/exo-icon-view.c: In function 'exo_icon_view_key_press_event':
    exo/exo-icon-view.c:2686:27: error: assignment to 'GdkWindow *' {aka 'struct _GdkWindow *'} from incompatible pointer type 'GObject *' {aka 'struct _GObject *'} [-Wincompatible-pointer-types-Wincompatible-pointer-types]
     2686 |     new_event->key.window = g_object_ref (G_OBJECT (gtk_widget_get_window (GTK_WIDGET(icon_view->priv->search_entry))));
          |                           ^
---
 pkgs/by-name/sp/spaceFM/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/sp/spaceFM/package.nix b/pkgs/by-name/sp/spaceFM/package.nix
index 418f285bd6cf..da44ad45380c 100644
--- a/pkgs/by-name/sp/spaceFM/package.nix
+++ b/pkgs/by-name/sp/spaceFM/package.nix
@@ -1,6 +1,7 @@
 {
   pkgs,
   fetchFromGitHub,
+  fetchpatch,
   lib,
   stdenv,
   gtk3,
@@ -35,6 +36,14 @@ stdenv.mkDerivation rec {
 
     # restrict GDK backends to only X11
     ./x11-only.patch
+
+    # gcc-14 build fix from:
+    #   https://github.com/IgnorantGuru/spacefm/pull/816
+    (fetchpatch {
+      name = "gcc-14.patch";
+      url = "https://github.com/IgnorantGuru/spacefm/commit/98efb1f43e6339b3ceddb9f65ee85e26790fefdf.patch";
+      hash = "sha256-dau1AMnSBsp8iDrjoo0WTnFQ13vNZW2kM4qz0B/beDI=";
+    })
   ];
 
   # Workaround build failure on -fno-common toolchains:
