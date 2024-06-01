From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] pbzx: fix build with musl libc
Date: Sat, 01 Jun 2024 14:21:06 +0000
Message-ID: <316437.patch.4c2e720a58bc@nixpkgs.nixlore.dev>
In-Reply-To: <316437@nixpkgs.nixlore.dev>
References: <316437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316437/commits/4c2e720a58bc4c6903147a34d9fd9699276d5986
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/pbzx/default.nix |  1 +
 pkgs/tools/compression/pbzx/stdin.patch | 53 +++++++++++++++++++++++++
 2 files changed, 54 insertions(+)
 create mode 100644 pkgs/tools/compression/pbzx/stdin.patch

diff --git a/pkgs/tools/compression/pbzx/default.nix b/pkgs/tools/compression/pbzx/default.nix
index 44555cd6ddbc..aa5692d14c51 100644
--- a/pkgs/tools/compression/pbzx/default.nix
+++ b/pkgs/tools/compression/pbzx/default.nix
@@ -9,6 +9,7 @@ stdenv.mkDerivation rec {
     rev = "v${version}";
     sha256 = "0bwd7wmnhpz1n5p39mh6asfyccj4cm06hwigslcwbb3pdwmvxc90";
   };
+  patches = [ ./stdin.patch ];
   buildInputs = [ xz xar ];
   buildPhase = ''
     ${stdenv.cc.targetPrefix}cc pbzx.c -llzma -lxar -o pbzx
diff --git a/pkgs/tools/compression/pbzx/stdin.patch b/pkgs/tools/compression/pbzx/stdin.patch
new file mode 100644
index 000000000000..f4fa23474387
--- /dev/null
+++ b/pkgs/tools/compression/pbzx/stdin.patch
@@ -0,0 +1,53 @@
+C standard defines `stdin` as a macro so we can’t use it as an
+identifier. See also
+https://lists.llvm.org/pipermail/llvm-commits/Week-of-Mon-20130506/173524.html
+
+--- a/pbzx.c
++++ b/pbzx.c
+@@ -34,7 +34,7 @@
+ 
+ /* Structure to hold the command-line options. */
+ struct options {
+-    bool stdin;    /* True if data should be read from stdin. */
++    bool usestdin; /* True if data should be read from stdin. */
+     bool noxar;    /* The input data is not a XAR archive but the pbzx Payload. */
+     bool help;     /* Print usage with details and exit. */
+     bool version;  /* Print version and exit. */
+@@ -74,7 +74,7 @@
+         /* Skip arguments that are not flags. */
+         if (argv[i][0] != '-') continue;
+         /* Match available arguments. */
+-        if      (strcmp(argv[i], "-")  == 0) opts->stdin = true;
++        if      (strcmp(argv[i], "-")  == 0) opts->usestdin = true;
+         else if (strcmp(argv[i], "-n") == 0) opts->noxar = true;
+         else if (strcmp(argv[i], "-h") == 0) opts->help = true;
+         else if (strcmp(argv[i], "-v") == 0) opts->version = true;
+@@ -204,9 +204,9 @@
+     parse_args(&argc, argv, &opts);
+     if (opts.version) version();
+     if (opts.help) usage(NULL);
+-    if (!opts.stdin && argc < 2)
++    if (!opts.usestdin && argc < 2)
+         usage("missing filename argument");
+-    else if ((!opts.stdin && argc > 2) || (opts.stdin && argc > 1))
++    else if ((!opts.usestdin && argc > 2) || (opts.usestdin && argc > 1))
+         usage("unhandled positional argument(s)");
+ 
+     char const* filename = NULL;
+@@ -216,7 +216,7 @@
+     struct stream stream;
+     stream_init(&stream);
+     bool success = false;
+-    if (opts.stdin) {
++    if (opts.usestdin) {
+         stream.type = STREAM_FP;
+         stream.fp = stdin;
+         success = true;
+@@ -291,6 +291,6 @@
+     }
+     free(zbuf);
+     lzma_end(&zs);
+-    if (!opts.stdin) stream_close(&stream);
++    if (!opts.usestdin) stream_close(&stream);
+     return 0;
+ }
