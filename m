From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libseccomp: fix out-of-bounds read
Date: Thu, 13 Feb 2025 12:03:53 +0000
Message-ID: <381731.patch.38af9d3c373b@nixpkgs.nixlore.dev>
In-Reply-To: <381731@nixpkgs.nixlore.dev>
References: <381731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381731/commits/38af9d3c373b5ff834f0f83aa3e02f2247e017f5
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the tests with musl, but we probably want this fix everywhere.
---
 pkgs/by-name/li/libseccomp/oob-read.patch | 37 +++++++++++++++++++++++
 pkgs/by-name/li/libseccomp/package.nix    |  6 +++-
 2 files changed, 42 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/li/libseccomp/oob-read.patch

diff --git a/pkgs/by-name/li/libseccomp/oob-read.patch b/pkgs/by-name/li/libseccomp/oob-read.patch
new file mode 100644
index 000000000000..c769abdf7e91
--- /dev/null
+++ b/pkgs/by-name/li/libseccomp/oob-read.patch
@@ -0,0 +1,37 @@
+From 904e9dee373eca499e976dce131f0baee06db2d6 Mon Sep 17 00:00:00 2001
+From: Alyssa Ross <hi@alyssa.is>
+Date: Thu, 13 Feb 2025 12:05:17 +0100
+Subject: [PATCH] api: fix seccomp_export_bpf_mem out-of-bounds read
+
+*len is the length of the destination buffer, but program->blks is
+probably not anywhere near that long.  It's already been checked above
+that BPF_PGM_SIZE(program) is less than or equal to *len, so that's
+the correct value to use here to avoid either reading or writing too
+much.
+
+I noticed this because tests/11-basic-basic_errors started failing on
+musl after e797591 ("all: add seccomp_precompute() functionality").
+
+Signed-off-by: Alyssa Ross <hi@alyssa.is>
+---
+Link: https://github.com/seccomp/libseccomp/pull/458
+
+ src/api.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/src/api.c b/src/api.c
+index adccef3..65a277a 100644
+--- a/src/api.c
++++ b/src/api.c
+@@ -786,7 +786,7 @@ API int seccomp_export_bpf_mem(const scmp_filter_ctx ctx, void *buf,
+ 		if (BPF_PGM_SIZE(program) > *len)
+ 			rc = _rc_filter(-ERANGE);
+ 		else
+-			memcpy(buf, program->blks, *len);
++			memcpy(buf, program->blks, BPF_PGM_SIZE(program));
+ 	}
+ 	*len = BPF_PGM_SIZE(program);
+ 
+-- 
+2.47.0
+
diff --git a/pkgs/by-name/li/libseccomp/package.nix b/pkgs/by-name/li/libseccomp/package.nix
index a06233a88a64..edc8f5a17666 100644
--- a/pkgs/by-name/li/libseccomp/package.nix
+++ b/pkgs/by-name/li/libseccomp/package.nix
@@ -19,6 +19,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-g7YIUjLRWIw3ncm5yuR7s3QHzyYubnSZPGG6ctKnhNw=";
   };
 
+  patches = [
+    ./oob-read.patch
+  ];
+
   outputs = [
     "out"
     "lib"
@@ -30,7 +34,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ gperf ];
   buildInputs = [ getopt ];
 
-  patchPhase = ''
+  postPatch = ''
     patchShebangs .
   '';
 
