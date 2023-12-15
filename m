From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/{sysctl,caddy}: improvements for `net.core.wmem_max`
Date: Fri, 15 Dec 2023 00:53:52 +0000
Message-ID: <274110.rc1427443762@nixpkgs.nixlore.dev>
In-Reply-To: <274110.patch.439350753ed2@nixpkgs.nixlore.dev>
References: <274110@nixpkgs.nixlore.dev> <274110.patch.439350753ed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274110#discussion_r1427443762
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/sysctl.nix b/nixos/modules/config/sysctl.nix
> @@ -21,19 +21,27 @@ in
>    options = {
>  
>      boot.kernel.sysctl = mkOption {
> -      type = types.submodule {
> +      type = let
> +        highestValueType = types.nullOr types.ints.unsigned // {

It would be good to put highestValueType to lib/types.nix.  Not a blocker for this PR though.
