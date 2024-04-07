From: "lolbinarycat" <lolbinarycat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add meta.repository (resurrected)
Date: Sun, 07 Apr 2024 17:27:06 +0000
Message-ID: <301947.rc1555015320@nixpkgs.nixlore.dev>
In-Reply-To: <301947.rc1555005353@nixpkgs.nixlore.dev>
References: <301947@nixpkgs.nixlore.dev> <301947.rc1555005353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301947#discussion_r1555015320
X-GitHub-Login: lolbinarycat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -454,6 +464,15 @@ let
>        hasOutput = out: builtins.elem out outputs;
>      in
>      {
> +      # get the default value for the meta.repository field.
> +      # the fetchFrom* fetchers set src.meta.homepage
> +      # NOTE: this will fail if src fails to eval, in that case either set meta.repository manually to prevent this default from being evaluated, or just make sure src doesn't fail to eval.

builtins.tryEval only catches throw errors.  this note was orignally made when packages enconering abort-class errors in `src` was fairly common (at the time this was causing eval to fail), although both of these issues have been fixed since then.
