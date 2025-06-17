From: "luigifab" <31816829+luigifab@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] Create include-paths.patch
Date: Tue, 17 Jun 2025 08:31:32 +0000
Message-ID: <417475.patch.821f42b77fdc@nixpkgs.nixlore.dev>
In-Reply-To: <417475@nixpkgs.nixlore.dev>
References: <417475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417475/commits/821f42b77fdc9659c080f694968cf10a24e63c3a
X-GitHub-Login: luigifab
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awf/include-paths.patch | 38 +++++++++++++++++++++++++
 1 file changed, 38 insertions(+)
 create mode 100644 pkgs/by-name/aw/awf/include-paths.patch

diff --git a/pkgs/by-name/aw/awf/include-paths.patch b/pkgs/by-name/aw/awf/include-paths.patch
new file mode 100644
index 000000000000..716b8e9c5099
--- /dev/null
+++ b/pkgs/by-name/aw/awf/include-paths.patch
@@ -0,0 +1,38 @@
+diff --git a/src/Makefile.am b/src/Makefile.am
+index 86b4032b7d..ef6ca3307f 100644
+--- a/src/Makefile.am
++++ b/src/Makefile.am
+@@ -3,27 +3,27 @@
+ if GTK5
+ bin_PROGRAMS += awf-gtk@GTK5_SUFFIX@
+ awf_gtk@GTK5_SUFFIX@_SOURCES = awf-gtk5.c
+-awf_gtk@GTK5_SUFFIX@_CPPFLAGS = $(GTK5_CFLAGS) $(LIBNOTIFY_CFLAGS) -I/usr/include/gtk-4.0/unix-print
++awf_gtk@GTK5_SUFFIX@_CPPFLAGS = $(GTK5_CFLAGS) $(LIBNOTIFY_CFLAGS) -I@gtk4@/include/gtk-4.0/unix-print
+ awf_gtk@GTK5_SUFFIX@_LDADD = $(GTK5_LIBS) $(LIBNOTIFY_LIBS)
+ endif
+ 
+ if GTK4
+ bin_PROGRAMS += awf-gtk@GTK4_SUFFIX@
+ awf_gtk@GTK4_SUFFIX@_SOURCES = awf-gtk4.c
+-awf_gtk@GTK4_SUFFIX@_CPPFLAGS = $(GTK4_CFLAGS) $(LIBNOTIFY_CFLAGS) -I/usr/include/gtk-4.0/unix-print
++awf_gtk@GTK4_SUFFIX@_CPPFLAGS = $(GTK4_CFLAGS) $(LIBNOTIFY_CFLAGS) -I@gtk4@/include/gtk-4.0/unix-print
+ awf_gtk@GTK4_SUFFIX@_LDADD = $(GTK4_LIBS) $(LIBNOTIFY_LIBS)
+ endif
+ 
+ if GTK3
+ bin_PROGRAMS += awf-gtk@GTK3_SUFFIX@
+ awf_gtk@GTK3_SUFFIX@_SOURCES = awf-gtk3.c
+-awf_gtk@GTK3_SUFFIX@_CPPFLAGS = $(GTK3_CFLAGS) $(LIBNOTIFY_CFLAGS) -I/usr/include/gtk-3.0/unix-print
++awf_gtk@GTK3_SUFFIX@_CPPFLAGS = $(GTK3_CFLAGS) $(LIBNOTIFY_CFLAGS) -I@gtk3@/include/gtk-3.0/unix-print
+ awf_gtk@GTK3_SUFFIX@_LDADD = $(GTK3_LIBS) $(LIBNOTIFY_LIBS)
+ endif
+ 
+ if GTK2
+ bin_PROGRAMS += awf-gtk@GTK2_SUFFIX@
+ awf_gtk@GTK2_SUFFIX@_SOURCES = awf-gtk2.c
+-awf_gtk@GTK2_SUFFIX@_CPPFLAGS = $(GTK2_CFLAGS) $(LIBNOTIFY_CFLAGS) -I/usr/include/gtk-unix-print-2.0
++awf_gtk@GTK2_SUFFIX@_CPPFLAGS = $(GTK2_CFLAGS) $(LIBNOTIFY_CFLAGS) -I@gtk2@/include/gtk-unix-print-2.0
+ awf_gtk@GTK2_SUFFIX@_LDADD = $(GTK2_LIBS) $(LIBNOTIFY_LIBS)
+-endif
+\ No newline at end of file
+++endif
