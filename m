From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] siyuan: add desktop entry & icon, enable wayland ime
Date: Sat, 24 Aug 2024 23:54:59 +0000
Message-ID: <337021.rc1730174529@nixpkgs.nixlore.dev>
In-Reply-To: <337021.rc1730173827@nixpkgs.nixlore.dev>
References: <337021@nixpkgs.nixlore.dev> <337021.rc1730173827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337021#discussion_r1730174529
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/siyuan/package.nix b/pkgs/by-name/si/siyuan/package.nix
> @@ -20,8 +24,17 @@ let
> [...]
> +    comment = "Personal knowledge management system";
> +    icon = "siyuan";
> +    exec = "siyuan %u";
> +    categories = [ "Office" ];
> +  };
>  in
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation (finalAttrs: rec {

Note:
`finalAttrs` is used for recursion.
You can achieve recursion by just writing `finalAttrs.foobar` instead of just writing `foobar`.
