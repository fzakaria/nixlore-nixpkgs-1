From: "arthsmn" <arth.sh@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notejot: fix build with new vala
Date: Fri, 01 Dec 2023 22:54:18 +0000
Message-ID: <271543.patch.4a4f913117de@nixpkgs.nixlore.dev>
In-Reply-To: <271543@nixpkgs.nixlore.dev>
References: <271543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271543/commits/4a4f913117de1787b1fd4b00d6beb2826f615618
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Credits: https://github.com/lainsce/notejot/issues/395#issuecomment-1783784736
---
 pkgs/applications/misc/notejot/default.nix    |  5 ++++
 pkgs/applications/misc/notejot/new-vala.patch | 26 +++++++++++++++++++
 2 files changed, 31 insertions(+)
 create mode 100644 pkgs/applications/misc/notejot/new-vala.patch

diff --git a/pkgs/applications/misc/notejot/default.nix b/pkgs/applications/misc/notejot/default.nix
index 798c15fffde9..1ba79d6ee587 100644
--- a/pkgs/applications/misc/notejot/default.nix
+++ b/pkgs/applications/misc/notejot/default.nix
@@ -41,6 +41,11 @@ stdenv.mkDerivation rec {
     libgee
   ];
 
+  # FIXME: test if next release fixes this
+  patches = [
+    ./new-vala.patch
+  ];
+
   passthru.updateScript = nix-update-script { };
 
   meta = with lib; {
diff --git a/pkgs/applications/misc/notejot/new-vala.patch b/pkgs/applications/misc/notejot/new-vala.patch
new file mode 100644
index 000000000000..e351e9d26746
--- /dev/null
+++ b/pkgs/applications/misc/notejot/new-vala.patch
@@ -0,0 +1,26 @@
+From c6a7cfcb792de63fb51eb174f9f3d4e02f6a2ce1 Mon Sep 17 00:00:00 2001
+From: "Benjamin A. Beasley" <code@musicinmybrain.net>
+Date: Fri, 14 Apr 2023 19:35:47 -0400
+Subject: [PATCH] Simplify an overcomplicated Boolean expression
+
+Fixes an order-of operations issue (fixes #395).
+---
+ src/Views/NoteContentView.vala | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/Views/NoteContentView.vala b/src/Views/NoteContentView.vala
+index ba6c608..702faae 100644
+--- a/src/Views/NoteContentView.vala
++++ b/src/Views/NoteContentView.vala
+@@ -247,7 +247,7 @@ public class Notejot.NoteContentView : View {
+             if (((Adw.Leaflet)MiscUtils.find_ancestor_of_type<Adw.Leaflet>(this)).folded) {
+                 back2_button.visible = false;
+             } else {
+-                back2_button.visible = ((MainWindow)MiscUtils.find_ancestor_of_type<MainWindow>(this)).sgrid.get_visible_child_name () == "notegrid" != false ? true : false;
++                back2_button.visible = ((MainWindow)MiscUtils.find_ancestor_of_type<MainWindow>(this)).sgrid.get_visible_child_name () == "notegrid";
+             }
+             back2_button.clicked.connect (() => {
+                 ((Adw.Leaflet)MiscUtils.find_ancestor_of_type<Adw.Leaflet>(this)).set_visible_child (((MainWindow)MiscUtils.find_ancestor_of_type<MainWindow>(this)).sgrid);
+-- 
+2.41.0
+
