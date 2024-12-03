From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: support structuredAttrs in inputDerivation
Date: Tue, 03 Dec 2024 16:54:41 +0000
Message-ID: <361233.rc1868081960@nixpkgs.nixlore.dev>
In-Reply-To: <361233.patch.6648c58eae48@nixpkgs.nixlore.dev>
References: <361233@nixpkgs.nixlore.dev> <361233.patch.6648c58eae48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361233#discussion_r1868081960
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -613,13 +613,16 @@ extendDerivation
> [...]
>         builder = stdenv.shell;
> -       # The bash builtin `export` dumps all current environment variables,
> +       # The builtin `declare -p` dumps all bash and environment variables,
>         # which is where all build input references end up (e.g. $PATH for
>         # binaries). By writing this to $out, Nix can find and register
>         # them as runtime dependencies (since Nix greps for store paths
>         # through $out to find them)
>         args = [ "-c" ''

```suggestion
       args = [ "-c"
         # This build script does not use setup.sh or stdenv, to keep
         # the env most pristine. This gives us a very bare bones env,
         # hence the extra/duplicated compatibility logic and "pure bash" style.
         ''
```
