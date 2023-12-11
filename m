From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra_unstable: add patch for fixing accessing git inputs on flakes
Date: Mon, 11 Dec 2023 14:11:22 +0000
Message-ID: <273388.rc1422521185@nixpkgs.nixlore.dev>
In-Reply-To: <273388.patch.cd1eb081adb5@nixpkgs.nixlore.dev>
References: <273388@nixpkgs.nixlore.dev> <273388.patch.cd1eb081adb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273388#discussion_r1422521185
X-GitHub-Login: lheckemann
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

Could we add that this should be removed when https://github.com/NixOS/nix/pull/9547 lands/is released/lands in a Nix version used by Hydra?
