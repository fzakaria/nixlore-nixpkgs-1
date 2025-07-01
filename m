From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] apko: 0.27.9 -> 0.29.1
Date: Tue, 01 Jul 2025 15:54:54 +0000
Message-ID: <421282.rc2177971176@nixpkgs.nixlore.dev>
In-Reply-To: <421282.patch.56eea6911fec@nixpkgs.nixlore.dev>
References: <421282@nixpkgs.nixlore.dev> <421282.patch.56eea6911fec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421282#discussion_r2177971176
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
> @@ -42,14 +44,18 @@ buildGoModule rec {
> [...]
> +  # skip tests on darwin due to some local networking failures
> +  # `__darwinAllowLocalNetworking = true;` wasn't sufficient for
> +  # aarch64 or x86_64
> +  doCheck = !stdenv.isDarwin;
>    preCheck = ''
>      # some tests require a writable HOME
> -    export HOME=$(mktemp -d)
> +    export HOME="$(mktemp -d)"

In the time that passed since I initially added that line, `writableTmpDirAsHomeHook` was added to nixpkgs and that should be used instead of arguing about the need of quotes here.

```diff
diff --git a/pkgs/by-name/ap/apko/package.nix b/pkgs/by-name/ap/apko/package.nix
index 3877102f9758..a7e7cbcaa8d2 100644
--- a/pkgs/by-name/ap/apko/package.nix
+++ b/pkgs/by-name/ap/apko/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitHub,
   installShellFiles,
   versionCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildGoModule (finalAttrs: {
@@ -48,10 +49,10 @@ buildGoModule (finalAttrs: {
   # `__darwinAllowLocalNetworking = true;` wasn't sufficient for
   # aarch64 or x86_64
   doCheck = !stdenv.isDarwin;
-  preCheck = ''
-    # some tests require a writable HOME
-    export HOME="$(mktemp -d)"
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
+  preCheck = ''
     # some test data include SOURCE_DATE_EPOCH (which is different from our default)
     # and the default version info which we get by unsetting our ldflags
     export SOURCE_DATE_EPOCH=0
```
