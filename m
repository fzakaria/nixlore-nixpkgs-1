From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] v4l-utils: fix build for musl
Date: Tue, 15 Jul 2025 10:58:57 +0000
Message-ID: <425387.patch.c03bcb202c44@nixpkgs.nixlore.dev>
In-Reply-To: <425387@nixpkgs.nixlore.dev>
References: <425387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425387/commits/c03bcb202c44e34e4a581f306091a8444c40858b
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 9e25ab57b1ca ("v4l-utils: 1.24.1 -> 1.30.1")
---
 pkgs/os-specific/linux/v4l-utils/default.nix |  25 +++--
 pkgs/os-specific/linux/v4l-utils/musl.patch  | 103 +++++++++++++++++++
 2 files changed, 121 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/os-specific/linux/v4l-utils/musl.patch

diff --git a/pkgs/os-specific/linux/v4l-utils/default.nix b/pkgs/os-specific/linux/v4l-utils/default.nix
index 67f3ad828bf1..6901cd0c18db 100644
--- a/pkgs/os-specific/linux/v4l-utils/default.nix
+++ b/pkgs/os-specific/linux/v4l-utils/default.nix
@@ -41,6 +41,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-wc9UnC7DzznrXse/FXMTSeYbJqIbXpY5IttCIzO64Zc=";
   };
 
+  patches = [
+    # Has been submitted upstream, but can't fetchurl/fetchpatch
+    # because patch doesn't know how to decode quoted-printable.
+    # https://lore.kernel.org/all/4dgJekVdP7lLqOQ6JNW05sRHSkRmLLMMQnEn8NGUHPoHDn4SBkaGlHUW89vkJJu3IeFDAh3p6mlplTJJlWJx8V4rr62-hd83quCJ2sIuqoA=@protonmail.com/
+    ./musl.patch
+  ];
+
   outputs =
     [ "out" ]
     ++ lib.optional withUtils "lib"
@@ -49,13 +56,17 @@ stdenv.mkDerivation (finalAttrs: {
       "dev"
     ];
 
-  mesonFlags = [
-    (lib.mesonBool "v4l-utils" withUtils)
-    (lib.mesonEnable "qv4l2" withQt)
-    (lib.mesonEnable "qvidcap" withQt)
-    (lib.mesonOption "gconvsysdir" "${glibc.out}/lib/gconv")
-    (lib.mesonOption "udevdir" "${placeholder "out"}/lib/udev")
-  ];
+  mesonFlags =
+    [
+      (lib.mesonBool "v4l-utils" withUtils)
+      (lib.mesonEnable "gconv" stdenv.hostPlatform.isGnu)
+      (lib.mesonEnable "qv4l2" withQt)
+      (lib.mesonEnable "qvidcap" withQt)
+      (lib.mesonOption "udevdir" "${placeholder "out"}/lib/udev")
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isGnu [
+      (lib.mesonOption "gconvsysdir" "${glibc.out}/lib/gconv")
+    ];
 
   postFixup = ''
     # Create symlink for V4l1 compatibility
diff --git a/pkgs/os-specific/linux/v4l-utils/musl.patch b/pkgs/os-specific/linux/v4l-utils/musl.patch
new file mode 100644
index 000000000000..eaaf9d0b5ad7
--- /dev/null
+++ b/pkgs/os-specific/linux/v4l-utils/musl.patch
@@ -0,0 +1,103 @@
+From fa120ba1a02437c762fc6a37a60728cac380aa41 Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Zsolt=20Vad=C3=A1sz?= <zsolt_vadasz@protonmail.com>
+Date: Sun, 11 May 2025 12:34:28 +0000
+Subject: [PATCH] v4l2-tracer: Allow building on systems using musl
+
+Signed-off-by: Zsolt Vadasz <zsolt_vadasz@protonmail.com>
+Message-ID: <4dgJekVdP7lLqOQ6JNW05sRHSkRmLLMMQnEn8NGUHPoHDn4SBkaGlHUW89vkJJu3IeFDAh3p6mlplTJJlWJx8V4rr62-hd83quCJ2sIuqoA=@protonmail.com>
+---
+ utils/v4l2-tracer/retrace.cpp | 24 ++++++++++++++++++++++++
+ 1 file changed, 24 insertions(+)
+
+diff --git a/utils/v4l2-tracer/retrace.cpp b/utils/v4l2-tracer/retrace.cpp
+index 010936c0..0acce10c 100644
+--- a/utils/v4l2-tracer/retrace.cpp
++++ b/utils/v4l2-tracer/retrace.cpp
+@@ -10,10 +10,14 @@ extern struct retrace_context ctx_retrace;
+ void retrace_mmap(json_object *mmap_obj, bool is_mmap64)
+ {
+ 	json_object *mmap_args_obj;
++#if defined(linux) && defined(__GLIBC__)
+ 	if (is_mmap64)
+ 		json_object_object_get_ex(mmap_obj, "mmap64", &mmap_args_obj);
+ 	else
+ 		json_object_object_get_ex(mmap_obj, "mmap", &mmap_args_obj);
++#else
++	json_object_object_get_ex(mmap_obj, "mmap", &mmap_args_obj);
++#endif
+ 
+ 	json_object *len_obj;
+ 	json_object_object_get_ex(mmap_args_obj, "len", &len_obj);
+@@ -46,16 +50,24 @@ void retrace_mmap(json_object *mmap_obj, bool is_mmap64)
+ 		return;
+ 
+ 	void *buf_address_retrace_pointer = nullptr;
++#if defined(linux) && defined(__GLIBC__)
+ 	if (is_mmap64)
+ 		buf_address_retrace_pointer = mmap64(0, len, prot, flags, fd_retrace, off);
+ 	else
+ 		buf_address_retrace_pointer = mmap(0, len, prot, flags, fd_retrace, off);
++#else
++	buf_address_retrace_pointer = mmap(0, len, prot, flags, fd_retrace, off);
++#endif
+ 
+ 	if (buf_address_retrace_pointer == MAP_FAILED) {
++#if defined(linux) && defined(__GLIBC__)
+ 		if (is_mmap64)
+ 			perror("mmap64");
+ 		else
+ 			perror("mmap");
++#else
++        perror("mmap");
++#endif
+ 		debug_line_info();
+ 		print_context();
+ 		exit(EXIT_FAILURE);
+@@ -116,10 +128,14 @@ void retrace_open(json_object *jobj, bool is_open64)
+ 	int fd_trace = json_object_get_int(fd_trace_obj);
+ 
+ 	json_object *open_args_obj;
++#if defined(linux) && defined(__GLIBC__)
+ 	if (is_open64)
+ 		json_object_object_get_ex(jobj, "open64", &open_args_obj);
+ 	else
+ 		json_object_object_get_ex(jobj, "open", &open_args_obj);
++#else
++	json_object_object_get_ex(jobj, "open", &open_args_obj);
++#endif
+ 
+ 	json_object *path_obj;
+ 	std::string path_trace;
+@@ -148,10 +164,14 @@ void retrace_open(json_object *jobj, bool is_open64)
+ 		mode = s2number(json_object_get_string(mode_obj));
+ 
+ 	int fd_retrace = 0;
++#if defined(linux) && defined(__GLIBC__)
+ 	if (is_open64)
+ 		fd_retrace = open64(path_retrace.c_str(), oflag, mode);
+ 	else
+ 		fd_retrace = open(path_retrace.c_str(), oflag, mode);
++#else
++	fd_retrace = open(path_retrace.c_str(), oflag, mode);
++#endif
+ 
+ 	if (fd_retrace <= 0) {
+ 		line_info("\n\tCan't open: %s", path_retrace.c_str());
+@@ -162,10 +182,14 @@ void retrace_open(json_object *jobj, bool is_open64)
+ 
+ 	if (is_verbose() || errno != 0) {
+ 		fprintf(stderr, "path: %s ", path_retrace.c_str());
++#if defined(linux) && defined(__GLIBC__)
+ 		if (is_open64)
+ 			perror("open64");
+ 		else
+ 			perror("open");
++#else
++		perror("open");
++#endif
+ 		debug_line_info();
+ 		print_context();
+ 	}
+-- 
+2.49.0
+
