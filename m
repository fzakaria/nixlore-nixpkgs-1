From: "MarcFontaine" <MarcFontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grig: fix for hamlib-4.6.2
Date: Mon, 05 May 2025 09:19:45 +0000
Message-ID: <404320.patch.678d8527a7a1@nixpkgs.nixlore.dev>
In-Reply-To: <404320@nixpkgs.nixlore.dev>
References: <404320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404320/commits/678d8527a7a180fce1164c1ea927be4b6f136481
X-GitHub-Login: MarcFontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grig/0001-Fix-grig-for-hamlib-4.6.2.patch | 34 +++++++++++
 .../grig/0001-Fix-grig-for-hamlib-4.6.x.patch | 56 -------------------
 pkgs/by-name/gr/grig/package.nix              |  2 +-
 3 files changed, 35 insertions(+), 57 deletions(-)
 create mode 100644 pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.2.patch
 delete mode 100644 pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.x.patch

diff --git a/pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.2.patch b/pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.2.patch
new file mode 100644
index 000000000000..5c754660bef1
--- /dev/null
+++ b/pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.2.patch
@@ -0,0 +1,34 @@
+diff --git a/src/rig-selector.c b/src/rig-selector.c
+index 425d41a..e040c0e 100644
+--- a/src/rig-selector.c
++++ b/src/rig-selector.c
+@@ -46,7 +46,7 @@ static void add     (GtkWidget *, gpointer);
+ static void delete  (GtkWidget *, gpointer);
+ static void edit    (GtkWidget *, gpointer);
+ static void cancel  (GtkWidget *, gpointer);
+-static void connect (GtkWidget *, gpointer);
++static void connectrig (GtkWidget *, gpointer);
+ static void selection_changed (GtkTreeSelection *sel, gpointer data);
+ 
+ static void render_civ (GtkTreeViewColumn *col,
+@@ -191,7 +191,7 @@ rig_selector_execute ()
+     g_signal_connect (G_OBJECT (cancbut), "clicked",
+                       G_CALLBACK (cancel), window);
+     g_signal_connect (G_OBJECT (conbut), "clicked",
+-                      G_CALLBACK (connect), window);
++                      G_CALLBACK (connectrig), window);
+     g_signal_connect (G_OBJECT (delbut), "clicked",
+                       G_CALLBACK (delete), NULL);
+     g_signal_connect (G_OBJECT (newbut), "clicked",
+@@ -439,7 +439,7 @@ static void cancel (GtkWidget *button, gpointer window)
+  * simply destroys the rig selector window and whereby control is returned
+  * to the main() function.
+  */
+-static void connect (GtkWidget *button, gpointer window)
++static void connectrig (GtkWidget *button, gpointer window)
+ {
+     
+     
+-- 
+2.47.0
+
diff --git a/pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.x.patch b/pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.x.patch
deleted file mode 100644
index 2ddbeb767705..000000000000
--- a/pkgs/by-name/gr/grig/0001-Fix-grig-for-hamlib-4.6.x.patch
+++ /dev/null
@@ -1,56 +0,0 @@
-diff --git a/src/main.c b/src/main.c
-index d16a7f7..2c596e9 100644
---- a/src/main.c
-+++ b/src/main.c
-@@ -125,7 +125,7 @@ static gint        grig_app_delete     (GtkWidget *, GdkEvent *, gpointer);
- static void        grig_app_destroy    (GtkWidget *, gpointer);
- static void        grig_show_help      (void);
- static void        grig_show_version   (void);
--static gint        grig_list_add       (const struct rig_caps *, void *);
-+static gint        grig_list_add       (struct rig_caps *, void *);
- static gint        grig_list_compare   (gconstpointer, gconstpointer);
- static void        grig_sig_handler    (int sig);
- 
-@@ -729,7 +729,7 @@ grig_list_rigs ()
-  * \sa grig_list_rigs, grig_list_compare
-  */
- static gint
--grig_list_add (const struct rig_caps *caps, void *array)
-+grig_list_add (struct rig_caps *caps, void *array)
- {
- 	grig_rig_info_t *info;
- 
-diff --git a/src/rig-selector.c b/src/rig-selector.c
-index 425d41a..e040c0e 100644
---- a/src/rig-selector.c
-+++ b/src/rig-selector.c
-@@ -46,7 +46,7 @@ static void add     (GtkWidget *, gpointer);
- static void delete  (GtkWidget *, gpointer);
- static void edit    (GtkWidget *, gpointer);
- static void cancel  (GtkWidget *, gpointer);
--static void connect (GtkWidget *, gpointer);
-+static void connectrig (GtkWidget *, gpointer);
- static void selection_changed (GtkTreeSelection *sel, gpointer data);
- 
- static void render_civ (GtkTreeViewColumn *col,
-@@ -191,7 +191,7 @@ rig_selector_execute ()
-     g_signal_connect (G_OBJECT (cancbut), "clicked",
-                       G_CALLBACK (cancel), window);
-     g_signal_connect (G_OBJECT (conbut), "clicked",
--                      G_CALLBACK (connect), window);
-+                      G_CALLBACK (connectrig), window);
-     g_signal_connect (G_OBJECT (delbut), "clicked",
-                       G_CALLBACK (delete), NULL);
-     g_signal_connect (G_OBJECT (newbut), "clicked",
-@@ -439,7 +439,7 @@ static void cancel (GtkWidget *button, gpointer window)
-  * simply destroys the rig selector window and whereby control is returned
-  * to the main() function.
-  */
--static void connect (GtkWidget *button, gpointer window)
-+static void connectrig (GtkWidget *button, gpointer window)
- {
-     
-     
--- 
-2.47.0
-
diff --git a/pkgs/by-name/gr/grig/package.nix b/pkgs/by-name/gr/grig/package.nix
index d6dfabd09375..f2782f140d75 100644
--- a/pkgs/by-name/gr/grig/package.nix
+++ b/pkgs/by-name/gr/grig/package.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     # https://github.com/fillods/grig/issues/22
-    ./0001-Fix-grig-for-hamlib-4.6.x.patch
+    ./0001-Fix-grig-for-hamlib-4.6.2.patch
   ];
 
   nativeBuildInputs = [
