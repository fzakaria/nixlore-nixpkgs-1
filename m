From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] Test nixos-rebuild --build-host
Date: Tue, 16 Jan 2024 06:55:25 +0000
Message-ID: <281130.rc1452994528@nixpkgs.nixlore.dev>
In-Reply-To: <281130.rc1452991532@nixpkgs.nixlore.dev>
References: <281130@nixpkgs.nixlore.dev> <281130.rc1452991532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281130#discussion_r1452994528
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -119,7 +145,7 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>  
>        # This test also ensures that sudo is not called without --use-remote-sudo
>        with subtest("Deploy to root@target"):
> -        deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target &>/dev/console")
> +        deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target --build-host builder &>/dev/console")

Ideally, we would have 4 tests for all combinations of `--target-host` and `--build-host` being present and not present
