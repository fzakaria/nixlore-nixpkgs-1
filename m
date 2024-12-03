From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv.mkDerivation: support structuredAttrs in inputDerivation
Date: Tue, 03 Dec 2024 16:54:47 +0000
Message-ID: <361233.rc1868082094@nixpkgs.nixlore.dev>
In-Reply-To: <361233.patch.6648c58eae48@nixpkgs.nixlore.dev>
References: <361233@nixpkgs.nixlore.dev> <361233.patch.6648c58eae48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361233#discussion_r1868082094
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
> @@ -613,13 +613,16 @@ extendDerivation
> [...]
> +       # The builtin `declare -p` dumps all bash and environment variables,
>         # which is where all build input references end up (e.g. $PATH for
>         # binaries). By writing this to $out, Nix can find and register
>         # them as runtime dependencies (since Nix greps for store paths
>         # through $out to find them)
>         args = [ "-c" ''
> -         export > $out
> +         # this works with and without structuredAttrs

```suggestion
         # placeholder works with and without structuredAttrs
```
