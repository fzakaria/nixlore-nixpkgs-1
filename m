From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] cctools: 973.0.1 -> 1010.6
Date: Sat, 06 Jul 2024 22:42:19 +0000
Message-ID: <307880.rc1667487558@nixpkgs.nixlore.dev>
In-Reply-To: <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
References: <307880@nixpkgs.nixlore.dev> <307880.patch.9f68d60b5c2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307880#discussion_r1667487558
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cc/cctools/package.nix b/pkgs/by-name/cc/cctools/package.nix
> @@ -0,0 +1,142 @@
> [...]
> +    ./0001-Fix-build-issues-with-misc-redo_prebinding.c.patch
> +    # Use libcd_is_blob_a_linker_signature as defined in the libcodedirectory.h header
> +    ./0002-Rely-on-libcd_is_blob_a_linker_signature.patch
> +    # cctools uses availability checks for `utimensat`, but it checks the wrong version.
> +    # Also, provide a definition to avoid implicit function definition errors.
> +    ./0003-Fix-utimensat-compatability-with-the-10.12-SDK.patch
> +    # Use the nixpkgs clang’s path as the prefix.
> +    ./0004-Use-nixpkgs-clang-with-the-assembler-driver.patch

this patch also adds gas, from looking at the diff. could the patch be written like.

untested 004 patch
```diff
diff --git a/as/driver.c b/as/driver.c
index a0d49ad..853116d 100644
--- a/as/driver.c
+++ b/as/driver.c
@@ -27,8 +27,8 @@ int argc,
 char **argv,
 char **envp)
 {
-    const char *LIB = "../libexec/as/";
-    const char *LOCALLIB = "../local/libexec/as/";
+    const char *LIB = "/libexec/as/";
+    const char *LOCALLIB = LIB;
     const char *AS = "/as";
 
     int i, j;
@@ -36,7 +36,7 @@ char **envp)
     char *p, c, *arch_name, *as, *as_local;
     char **new_argv;
     const char *CLANG = "clang";
-    char *prefix, buf[MAXPATHLEN], resolved_name[PATH_MAX];
+    char *prefix = "@clang-unwrapped@";
     uint32_t bufsize;
     struct arch_flag arch_flag;
     const struct arch_flag *arch_flags, *family_arch_flag;
@@ -50,22 +50,6 @@ char **envp)
 	qflag = FALSE;
 	Qflag = FALSE;
 	some_input_files = FALSE;
-	/*
-	 * Construct the prefix to the assembler driver.
-	 */
-	bufsize = MAXPATHLEN;
-	p = buf;
-	i = _NSGetExecutablePath(p, &bufsize);
-	if(i == -1){
-	    p = allocate(bufsize);
-	    _NSGetExecutablePath(p, &bufsize);
-	}
-	prefix = realpath(p, resolved_name);
-	if(prefix == NULL)
-	    system_fatal("realpath(3) for %s failed", p);
-	p = rindex(prefix, '/');
-	if(p != NULL)
-	    p[1] = '\0';
 	/*
 	 * Process the assembler flags exactly like the assembler would (except
 	 * let the assembler complain about multiple flags, bad combinations of
@@ -362,6 +346,8 @@ char **envp)
 		exit(1);
 	}
 
+        prefix = "@gas@";
+
 	/*
 	 * If this assembler exist try to run it else print an error message.
 	 */

```
makes the intention a little clearer from just looking at the patch with out knowledge of the substitute that takes place in postPatch
