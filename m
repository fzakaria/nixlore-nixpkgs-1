From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: add patch for fixing accessing git inputs on flakes
Date: Thu, 14 Dec 2023 00:10:37 +0000
Message-ID: <273388.rc1426010914@nixpkgs.nixlore.dev>
In-Reply-To: <273388.rc1422521185@nixpkgs.nixlore.dev>
References: <273388@nixpkgs.nixlore.dev> <273388.rc1422521185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273388#discussion_r1426010914
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/hydra/unstable.nix b/pkgs/development/tools/misc/hydra/unstable.nix
> @@ -132,6 +133,15 @@ stdenv.mkDerivation rec {
>      hash = "sha256-FjyMb5ZbPa2GLrRuFMUP/foKb0KvXFKThvgc9faFIw8=";
>    };
>  
> +  patches = [
> +    # hydra-eval-jobs: don't use restrict-eval for Flakes
> +    # https://github.com/NixOS/hydra/pull/1257

I can confirm that building nix 2.19 with this patch and overriding the nix used hydra, evaluation works again but needs adjustment for allowed-uris.
