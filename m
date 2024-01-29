From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Handle too-long tmpdir paths on macOS
Date: Mon, 29 Jan 2024 06:41:47 +0000
Message-ID: <283406.rc1469135916@nixpkgs.nixlore.dev>
In-Reply-To: <283406.patch.d45acb545750@nixpkgs.nixlore.dev>
References: <283406@nixpkgs.nixlore.dev> <283406.patch.d45acb545750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283406#discussion_r1469135916
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -119,7 +119,9 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>  
>        # This test also ensures that sudo is not called without --use-remote-sudo
>        with subtest("Deploy to root@target"):
> -        deployer.succeed("nixos-rebuild switch -I nixos-config=/root/configuration-1.nix --target-host root@target &>/dev/console")
> +        tmp_dir = "/var/folder/veryveryveryveryverylongpathnamethatdoesnotworkwithcontrolpath"

I think you should make a separate subtest for this
