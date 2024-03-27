From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/networking: add `networking.machineId`
Date: Wed, 27 Mar 2024 14:30:18 +0000
Message-ID: <286140.rc1541229022@nixpkgs.nixlore.dev>
In-Reply-To: <286140.rc1540932016@nixpkgs.nixlore.dev>
References: <286140@nixpkgs.nixlore.dev> <286140.rc1540932016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286140#discussion_r1541229022
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -541,6 +544,28 @@ in
>        '';
>      };
>  
> +    networking.machineId = mkOption {

The machine ID should be readable to all applications running on the local machine. If you don't expose the Nix store over the network or publish your configuration (e.g. on GitHub) it's fine. However for those two use-cases it would indeed be useful to provide the machine ID as a file outside of the Nix store. However then we lose the ability to automatically derive the hostid from the machine ID.
The docs you mention bring up another very important point: We must not derive the hostid by just taking a slice of the machine ID and need to instead use the procedure from the docs. I actually have this implemented properly in my local config and will provide a fix later.
