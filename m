From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-rebuild: fix issues when using `--target-host`
Date: Fri, 05 Jan 2024 05:27:28 +0000
Message-ID: <277642.rc1442507007@nixpkgs.nixlore.dev>
In-Reply-To: <277642.rc1441947695@nixpkgs.nixlore.dev>
References: <277642@nixpkgs.nixlore.dev> <277642.rc1441947695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277642#discussion_r1442507007
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nixos-rebuild-target-host.nix b/nixos/tests/nixos-rebuild-target-host.nix
> @@ -0,0 +1,96 @@
> [...]
> +  name = "nixos-rebuild-target-host";
> +
> +  nodes = {
> +    deployer = { lib, ... }: {
> +      imports = [ ../modules/profiles/installation-device.nix ];
> +
> +      networking.interfaces.eth1.ipv4.addresses = [ { address = deployerAddress; prefixLength = 24; } ];
> +      networking.hosts.${targetAddress} = [ "target" ];

Done :+1:
