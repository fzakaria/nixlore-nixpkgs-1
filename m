From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix SSH in initrd
Date: Mon, 01 Jul 2024 12:47:54 +0000
Message-ID: <323796.rc1661002673@nixpkgs.nixlore.dev>
In-Reply-To: <323796.r2151303722@nixpkgs.nixlore.dev>
References: <323796@nixpkgs.nixlore.dev> <323796.r2151303722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323796#discussion_r1661002673
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/initrd-network-ssh/default.nix b/nixos/tests/initrd-network-ssh/default.nix
> @@ -11,6 +11,14 @@ import ../make-test-python.nix ({ lib, pkgs, ... }:
> [...]
> +        boot.initrd.systemd = {
> +          services.boot-blocker = {
> +            before = [ "initrd.target" ];
> +            wantedBy = [ "initrd.target" ];
> +            script = "sleep infinity";
> +            serviceConfig.Type = "oneshot";
> +          };
> +        };

Just use `testing.initrdBackdoor = true;`
