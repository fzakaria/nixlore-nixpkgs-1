From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ncdu on Darwin unexpectedly depends on zig as runtime input
Date: Thu, 23 May 2024 10:01:31 +0000
Message-ID: <299680.c2126712998@nixpkgs.nixlore.dev>
In-Reply-To: <299680@nixpkgs.nixlore.dev>
References: <299680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299680#issuecomment-2126712998
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm `removeReferencesTo` fixes the problem for `zf` on aarch64-darwin.

```sh
$ git checkout -b tmp af8b9db5c00f1a8e4b83578acc578ff7d823b786
$ nix build -f . zf
$ nix path-info --recursive result/ | grep zig
/nix/store/k172149v5q8jfxqji4blvs830pdm7xv4-zig-0.11.0
```

After apply this patch:

```diff
iff --git a/pkgs/tools/misc/zf/default.nix b/pkgs/tools/misc/zf/default.nix
index 402fbbb5f697..96230ad5d91c 100644
--- a/pkgs/tools/misc/zf/default.nix
+++ b/pkgs/tools/misc/zf/default.nix
@@ -5,6 +5,7 @@
 , testers
 , zig_0_11
 , callPackage
+, removeReferencesTo
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -20,6 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     installShellFiles
+    removeReferencesTo
     zig_0_11.hook
   ];
 
@@ -27,6 +29,10 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s ${callPackage ./deps.nix { }} $ZIG_GLOBAL_CACHE_DIR/p
   '';
 
+  postFixup = ''
+    find "$out" -type f -exec remove-references-to -t ${zig_0_11} '{}' +
+  '';
+
   postInstall = ''
     installManPage doc/zf.1
     installShellCompletion \
```

`zig` is no longer in the closure:

```sh
$ nix build -f . zf
$ nix path-info --recursive result/ | grep zig
```

And the binary still works:

```sh
$ ./result/bin/zf --help
Usage: zf [options]

-d, --delimiter DELIMITER  Set the delimiter used to split candidates (default \n)
-0                         Shorthand for -d'\0' to split on null bytes
-f, --filter QUERY         Skip interactive use and filter using the given query
    --height HEIGHT        The height of the interface in rows (default 10)
-k, --keep-order           Don't sort by rank and preserve order of lines read on stdin
-l, --lines LINES          Alias of --height (deprecated)
-p, --plain                Treat input as plaintext and disable filepath matching features
-v, --version              Show version information and exit
-h, --help                 Display this help and exit
```

PS: `ncdu` was fixed by upgrading to zig_0_12 https://github.com/NixOS/nixpkgs/pull/307243, and `removeReferencesTo` is not needed for zig_0_12 on darwin.
