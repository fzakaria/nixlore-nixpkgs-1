From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchurl: Add hook for rewriting/filtering URLs
Date: Sat, 24 May 2025 12:51:40 +0000
Message-ID: <410186.rc2105808534@nixpkgs.nixlore.dev>
In-Reply-To: <410186.rc2105309944@nixpkgs.nixlore.dev>
References: <410186@nixpkgs.nixlore.dev> <410186.rc2105309944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410186#discussion_r2105808534
X-GitHub-Login: jherland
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

Yes, it would be quite simple to do this for `fetchurlBoot`, but the problem is the behavior of `fetchurl` which is split between `default.nix` and `builder.sh` in the same directory: The mirrors are only resolved in `builder.sh`, after we've left the world of nix behind. AFAICS, to do the same there would require first move the mirroring logic from `builder.sh` to `default.nix` (rewriting it from shell to nix), and that felt like overkill for this PR.
