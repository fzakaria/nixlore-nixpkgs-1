From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix --install-bootloader flag with systemd-run
Date: Mon, 23 Oct 2023 21:32:27 +0000
Message-ID: <262724.rc1369287705@nixpkgs.nixlore.dev>
In-Reply-To: <262724.patch.65cb8b4e01c4@nixpkgs.nixlore.dev>
References: <262724@nixpkgs.nixlore.dev> <262724.patch.65cb8b4e01c4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262724#discussion_r1369287705
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
> @@ -569,7 +569,8 @@ in {
>    nix-serve-ssh = handleTest ./nix-serve-ssh.nix {};
>    nixops = handleTest ./nixops/default.nix {};
>    nixos-generate-config = handleTest ./nixos-generate-config.nix {};
> -  nixos-rebuild-specialisations = handleTest ./nixos-rebuild-specialisations.nix {};
> +  nixos-rebuild-install-bootloader = handleTestOn ["x86_64-linux"] ./nixos-rebuild-install-bootloader.nix {};
> +  nixos-rebuild-specialisations = handleTest ["x86_64-linux"] ./nixos-rebuild-specialisations.nix {};

This should have been `handleTestOn`.
