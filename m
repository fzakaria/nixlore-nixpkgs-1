From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: Add hook for rewriting/filtering URLs
Date: Fri, 23 May 2025 19:42:00 +0000
Message-ID: <410186.rc2105309944@nixpkgs.nixlore.dev>
In-Reply-To: <410186.patch.abda866f1721@nixpkgs.nixlore.dev>
References: <410186@nixpkgs.nixlore.dev> <410186.patch.abda866f1721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410186#discussion_r2105309944
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchurl/boot.nix b/pkgs/build-support/fetchurl/boot.nix
> @@ -28,7 +31,15 @@ import <nix/fetchurl.nix> {
> [...]
> +        if builtins.isString u then
> +          u
> +        else
> +          throw "rewriteURL deleted the only URL passed to fetchurlBoot (was ${url})";
> +      m = builtins.match "mirror://([a-z]+)/(.*)" url_;
>      in
> -    if m == null then url else builtins.head (mirrors.${builtins.elemAt m 0}) + (builtins.elemAt m 1);
> +    if m == null then url_ else builtins.head (mirrors.${builtins.elemAt m 0}) + (builtins.elemAt m 1);

No objections from me this all looks reasonable but I don't quite understand why you can't rewrite after the resolving of mirrors here? It seems as simple as storing and checking the value after the if statement but I'm sure I'm mistaken for some reason.
