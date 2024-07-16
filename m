From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smatch: fix include path for standard headers
Date: Tue, 16 Jul 2024 00:21:24 +0000
Message-ID: <327513.patch.d3f7bc4a1e8b@nixpkgs.nixlore.dev>
In-Reply-To: <327513@nixpkgs.nixlore.dev>
References: <327513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327513/commits/d3f7bc4a1e8b520b37ec73848b863e8ee31d2ab3
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smatch/fix_include_path.patch | 58 +++++++++++++++++++
 pkgs/by-name/sm/smatch/package.nix            | 31 +++++++---
 2 files changed, 80 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/by-name/sm/smatch/fix_include_path.patch

diff --git a/pkgs/by-name/sm/smatch/fix_include_path.patch b/pkgs/by-name/sm/smatch/fix_include_path.patch
new file mode 100644
index 000000000000..af6de589f9e9
--- /dev/null
+++ b/pkgs/by-name/sm/smatch/fix_include_path.patch
@@ -0,0 +1,58 @@
+diff --git a/pre-process.c b/pre-process.c
+index 457685c0..006209ad 100644
+--- a/pre-process.c
++++ b/pre-process.c
+@@ -2410,32 +2410,27 @@ static void do_preprocess(struct token **list)
+ 
+ void init_include_path(void)
+ {
+-	FILE *fp;
+-	char path[256];
+-	char arch[32];
+-	char os[32];
+-
+-	fp = popen("/bin/uname -m", "r");
+-	if (!fp)
+-		return;
+-	if (!fgets(arch, sizeof(arch) - 1, fp))
+-		return;
+-	pclose(fp);
+-	if (arch[strlen(arch) - 1] == '\n')
+-		arch[strlen(arch) - 1] = '\0';
+-
+-	fp = popen("/bin/uname -o", "r");
+-	if (!fp)
+-		return;
+-	fgets(os, sizeof(os) - 1, fp);
+-	pclose(fp);
+-
+-	if (strcmp(os, "GNU/Linux\n") != 0)
+-		return;
+-	strcpy(os, "linux-gnu");
+-
+-	snprintf(path, sizeof(path), "/usr/include/%s-%s/", arch, os);
+-	add_pre_buffer("#add_system \"%s/\"\n", path);
++	add_pre_buffer("#add_system \"%s/\"\n", "@clang@");
++	add_pre_buffer("#add_system \"%s/\"\n", "@libc@");
++
++    bool collect = false;
++    char *nix_cflags = getenv("NIX_CFLAGS_COMPILE");
++    if (nix_cflags == NULL)
++        return;
++
++    for (
++        char *token = strtok(nix_cflags, " ");
++        token != NULL;
++        token = strtok(NULL, " ")
++    ) {
++        if (collect && *token == '/') {
++	        add_pre_buffer("#add_system \"%s/\"\n", token);
++            collect = false;
++            continue;
++        }
++        if (!strcmp(token, "-isystem"))
++            collect = true;
++    }
+ }
+ 
+ struct token * preprocess(struct token *token)
diff --git a/pkgs/by-name/sm/smatch/package.nix b/pkgs/by-name/sm/smatch/package.nix
index fe6514e15d92..7c13cf571ab8 100644
--- a/pkgs/by-name/sm/smatch/package.nix
+++ b/pkgs/by-name/sm/smatch/package.nix
@@ -5,31 +5,44 @@
   pkg-config,
   sqlite,
   openssl,
-  buildllvmsparse ? false,
-  buildc2xml ? false,
   libllvm,
   libxml2,
+  replaceVars,
+  llvmPackages,
+  buildllvmsparse ? false,
+  buildc2xml ? false,
 }:
 let
   version = "1.73";
 in
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "smatch";
   inherit version;
 
   src = fetchFromGitHub {
     owner = "error27";
     repo = "smatch";
-    rev = version;
-    sha256 = "sha256-Pv3bd2cjnQKnhH7TrkYWfDEeaq6u/q/iK1ZErzn6bME=";
+    tag = finalAttrs.version;
+    hash = "sha256-Pv3bd2cjnQKnhH7TrkYWfDEeaq6u/q/iK1ZErzn6bME=";
   };
 
-  NIX_CFLAGS_COMPILE = lib.optionals stdenv.cc.isClang [
-    "-Wno-incompatible-function-pointer-types"
+  patches = [
+    ./remove_const.patch
+    (
+      let
+        clang-major = lib.versions.major (lib.getVersion llvmPackages.clang-unwrapped);
+        clang-lib = lib.getLib llvmPackages.clang-unwrapped;
+      in
+      replaceVars ./fix_include_path.patch {
+        clang = "${clang-lib}/lib/clang/${clang-major}/include";
+        libc = "${lib.getDev stdenv.cc.libc}/include";
+      }
+    )
   ];
 
+  enableParallelBuilding = true;
+
   nativeBuildInputs = [ pkg-config ];
-  patches = [ ./remove_const.patch ];
 
   buildInputs =
     [
@@ -51,4 +64,4 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
   };
-}
+})
