From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gccNGPackages: init
Date: Sun, 30 Nov 2025 10:15:55 +0000
Message-ID: <414299.rc2573565059@nixpkgs.nixlore.dev>
In-Reply-To: <414299.rc2573260397@nixpkgs.nixlore.dev>
References: <414299@nixpkgs.nixlore.dev> <414299.rc2573260397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414299#discussion_r2573565059
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/ng/15/gcc/fix-collect2-paths.diff b/pkgs/development/compilers/gcc/ng/15/gcc/fix-collect2-paths.diff
> @@ -0,0 +1,315 @@
> [...]
> ++        p = find_a_file (&path, c_file_name, X_OK);
> ++    }
> ++
> ++  if (p)
> ++    c_file_name = p;
> ++
> ++  if (c_file_name) {
> ++    is_cross_compiler = strncmp(basename(c_file_name), target_machine, strlen(target_machine)) == 0;

```diff
diff --git a/pkgs/development/compilers/gcc/ng/15/gcc/fix-collect2-paths.diff b/pkgs/development/compilers/gcc/ng/15/gcc/fix-collect2-paths.diff
index 1fac49766044..eed303ae4a0b 100644
--- a/pkgs/development/compilers/gcc/ng/15/gcc/fix-collect2-paths.diff
+++ b/pkgs/development/compilers/gcc/ng/15/gcc/fix-collect2-paths.diff
@@ -155,7 +155,7 @@ index 268ac378b9c..8a5c606075a 100644
 +    c_file_name = p;
 +
 +  if (c_file_name) {
-+    is_cross_compiler = strncmp(basename(c_file_name), target_machine, strlen(target_machine)) == 0;
++    is_cross_compiler = strncmp(lbasename(c_file_name), target_machine, strlen(target_machine)) == 0;
 +  }
 +
 +  for (i = 0; i < USE_LD_MAX; i++)
```
this does indeed fix the build fwiw
