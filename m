From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtheora: fix ARM build
Date: Mon, 02 Jun 2025 19:40:27 +0000
Message-ID: <413319.rc2122008559@nixpkgs.nixlore.dev>
In-Reply-To: <413319.patch.8ae7fe9fd3fd@nixpkgs.nixlore.dev>
References: <413319@nixpkgs.nixlore.dev> <413319.patch.8ae7fe9fd3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413319#discussion_r2122008559
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtheora/package.nix b/pkgs/by-name/li/libtheora/package.nix
> @@ -53,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
>    };
>  
>    meta = {
> -    changelog = "https://gitlab.xiph.org/xiph/theora/-/releases/v${finalAttrs.version}";
> +    changelog = "https://gitlab.xiph.org/xiph/theora/-/releases/${finalAttrs.src.tag}";

Nit: `src` may be overridden and its `tag` property won't be present, which will make this error out. `version` is much more consistent
