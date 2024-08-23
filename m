From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTest.nix-upgrade: init
Date: Fri, 23 Aug 2024 04:28:40 +0000
Message-ID: <335672.rc1728330494@nixpkgs.nixlore.dev>
In-Reply-To: <335672.rc1726973225@nixpkgs.nixlore.dev>
References: <335672@nixpkgs.nixlore.dev> <335672.rc1726973225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335672#discussion_r1728330494
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nix/upgrade.nix b/nixos/tests/nix/upgrade.nix
> @@ -0,0 +1,111 @@
> [...]
> +
> +  nodes.machine =
> +    { lib, modulesPath, ... }:
> +    {
> +      imports = [ nixos-module ];
> +
> +      virtualisation.memorySize = 9192;
> +      virtualisation.cores = 4;

Not really, it helped when I was iterating to do the full eval + build inside the QEMU. Removing...
