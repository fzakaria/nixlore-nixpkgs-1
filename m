From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add meta.repository (resurrected)
Date: Sun, 07 Apr 2024 16:22:04 +0000
Message-ID: <301947.rc1555005353@nixpkgs.nixlore.dev>
In-Reply-To: <301947.patch.16139a4b97bb@nixpkgs.nixlore.dev>
References: <301947@nixpkgs.nixlore.dev> <301947.patch.16139a4b97bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301947#discussion_r1555005353
X-GitHub-Login: RaitoBezarius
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

Have you tried `builtins.tryEval` to catch the `src` evaluation errors and just put nothing in it?
