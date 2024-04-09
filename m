From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: re-add meta.repository (resurrected)
Date: Tue, 09 Apr 2024 09:16:35 +0000
Message-ID: <301947.rc1557288852@nixpkgs.nixlore.dev>
In-Reply-To: <301947.rc1555005353@nixpkgs.nixlore.dev>
References: <301947@nixpkgs.nixlore.dev> <301947.rc1555005353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301947#discussion_r1557288852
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

`abort`-class errors in evaluations are abnormal. Throwing in derivations is the only thing allowed to make evaluation fail.

Doing `src = { "x86_64-linux" = ...; }.${builtins.currentSystem}` is a mistake in nixpkgs, it requires at least:
`src = { ... }.${builtins.currentSystem} or (throw "Source not available on {...}")`

Thus, `tryEval` is the only thing you really really need in `checkMeta` for infaillible evaluations, all the other errors are *bugs* in nixpkgs and must be fixed as such because Hydra won't catch them neither.
