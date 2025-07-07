From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchurl: set SSL_CERT_FILE based on finalAttrs
Date: Mon, 07 Jul 2025 21:02:47 +0000
Message-ID: <420978.rc2191007613@nixpkgs.nixlore.dev>
In-Reply-To: <420978.patch.046698b5679b@nixpkgs.nixlore.dev>
References: <420978@nixpkgs.nixlore.dev> <420978.patch.046698b5679b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420978#discussion_r2191007613
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/builder.sh b/pkgs/build-support/fetchurl/builder.sh
> @@ -19,6 +19,12 @@ curl=(
>  )
>  
>  if ! [ -f "$SSL_CERT_FILE" ]; then
> +    for prefetchHash in $prefetchHashes; do

This won't work with the empty string:
```
$ nix build --impure --expr 'let pkgs = import <nixpkgs> {}; inherit (pkgs) lib; in pkgs.runCommand "test" { foo = [ "" "foo" "bar" ]; } "for word in $foo; do echo word=$word; done"' -L
test> word=foo
test> word=bar
error: builder for '/nix/store/rh88x0sdichl0i83nins9vvhdl18aplm-test.drv' failed to produce output path for output 'out' at '/nix/store/rh88x0sdichl0i83nins9vvhdl18aplm-test.drv.chroot/root/nix/store/za5xjvfqxb082f2dr67bpr45l1ifiyvs-test'
```
That's why I put the empty string inside the builder in my example... not really the best solution, but functional.
You'll need to split on spaces manually, I think. The value of `prefetchHashes` does have an extra space inside the build env, so that *should* work...
