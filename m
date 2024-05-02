From: "eyJhb" <eyJhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Thu, 02 May 2024 16:33:35 +0000
Message-ID: <286140.rc1587943553@nixpkgs.nixlore.dev>
In-Reply-To: <286140.rc1540932016@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.rc1540932016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1587943553
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -541,6 +544,28 @@ in
>        '';
>      };
>  
> +    networking.machineId = mkOption {

I should be fine to it as a option, and not as a file. The default permissions for `/etc/machine-id` is `-r--r--r-- 1 root root`, so it's world readable as @Luflosi also pointed out.

Fixing that the hostid is directly derived from machineid is fixed in the next  push (hopefully).
