From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lxd-agent: add system path for exec
Date: Thu, 28 Dec 2023 19:11:16 +0000
Message-ID: <277235.rc1437841052@nixpkgs.nixlore.dev>
In-Reply-To: <277235.rc1437824688@nixpkgs.nixlore.dev>
References: <277235@nixpkgs.nixlore.dev> <277235.rc1437824688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277235#discussion_r1437841052
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxd-agent.nix b/nixos/modules/virtualisation/lxd-agent.nix
> @@ -60,7 +60,13 @@ in {
> [...]
>        conflicts = [ "shutdown.target" ];
> -      path = [ pkgs.kmod pkgs.util-linux ];
> +      path = [
> +        pkgs.kmod
> +        pkgs.util-linux
> +
> +        # allow exec to find system binaries
> +        "/run/current-system/sw"

Oh, wow. Thanks for pointing that out.
