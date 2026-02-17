From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hareThirdParty.hare-ssh: enable auto-update
Date: Tue, 17 Feb 2026 22:30:36 +0000
Message-ID: <384200.rc2819382768@nixpkgs.nixlore.dev>
In-Reply-To: <384200.patch.0867f86054ba@nixpkgs.nixlore.dev>
References: <384200@nixpkgs.nixlore.dev> <384200.patch.0867f86054ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384200#discussion_r2819382768
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/hare-third-party/hare-ssh/default.nix b/pkgs/development/hare-third-party/hare-ssh/default.nix
> @@ -2,32 +2,40 @@
> [...]
> +  nix-update-script,
>    stdenv,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +let
> +  inherit (lib) licenses;
> +  inherit (lib.maintainers) patwid;

This is highly unusual and unnecessary.
