From: "Reno Dakota" <paparodeo@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk-engine-murrine: func prototypes for gcc-14
Date: Fri, 06 Dec 2024 00:15:38 +0000
Message-ID: <362250.patch.cd3815932f51@nixpkgs.nixlore.dev>
In-Reply-To: <362250@nixpkgs.nixlore.dev>
References: <362250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362250/commits/cd3815932f51b897d20279017403f642633b2b54
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add function prototypes to various include files to fix
implicit-function-declaration errors on gcc-14
---
 .../missing-prototypes.diff                   | 33 +++++++++++++++++++
 .../by-name/gt/gtk-engine-murrine/package.nix |  5 +++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/gt/gtk-engine-murrine/missing-prototypes.diff

diff --git a/pkgs/by-name/gt/gtk-engine-murrine/missing-prototypes.diff b/pkgs/by-name/gt/gtk-engine-murrine/missing-prototypes.diff
new file mode 100644
index 000000000000..4fb936bcc0b3
--- /dev/null
+++ b/pkgs/by-name/gt/gtk-engine-murrine/missing-prototypes.diff
@@ -0,0 +1,33 @@
+diff --git a/src/murrine_rc_style.h b/src/murrine_rc_style.h
+index 8e3d7a8..2823e7a 100644
+--- a/src/murrine_rc_style.h
++++ b/src/murrine_rc_style.h
+@@ -154,5 +154,6 @@ struct _MurrineRcStyleClass
+ };
+ 
+ GType murrine_rc_style_get_type	(void);
++void murrine_rc_style_register_types (GTypeModule *module);
+ 
+ #endif /* MURRINE_RC_STYLE_H */
+diff --git a/src/murrine_style.h b/src/murrine_style.h
+index 33ae51c..1646e6d 100644
+--- a/src/murrine_style.h
++++ b/src/murrine_style.h
+@@ -102,5 +102,6 @@ struct _MurrineStyleClass
+ };
+ 
+ GType murrine_style_get_type (void);
++void murrine_style_register_types (GTypeModule *module);
+ 
+ #endif /* MURRINE_STYLE_H */
+diff --git a/src/support.h b/src/support.h
+index e141067..4bf824e 100644
+--- a/src/support.h
++++ b/src/support.h
+@@ -149,4 +149,6 @@ G_GNUC_INTERNAL void murrine_get_notebook_tab_position (GtkWidget *widget,
+                                                         gboolean  *start,
+                                                         gboolean  *end);
+ 
++gboolean murrine_widget_is_ltr (GtkWidget *widget);
++gboolean murrine_object_is_a (const GObject * object, const gchar * type_name);
+ #endif /* SUPPORT_H */
diff --git a/pkgs/by-name/gt/gtk-engine-murrine/package.nix b/pkgs/by-name/gt/gtk-engine-murrine/package.nix
index 9c83bc4f47c8..f9f720b2ed40 100644
--- a/pkgs/by-name/gt/gtk-engine-murrine/package.nix
+++ b/pkgs/by-name/gt/gtk-engine-murrine/package.nix
@@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
     sha256 = "129cs5bqw23i76h3nmc29c9mqkm9460iwc8vkl7hs4xr07h8mip9";
   };
 
+  patches = [
+    # add prototypes to fix gcc-14 implicit-function-declaration errors
+    ./missing-prototypes.diff
+  ];
+
   strictDeps = true;
   nativeBuildInputs = [ pkg-config intltool ];
   buildInputs = [ gtk2 ];
