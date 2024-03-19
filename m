From: "FriedrichAltheide" <FriedrichAltheide@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: guest additions resize & clipboard fixes
Date: Tue, 19 Mar 2024 14:02:22 +0000
Message-ID: <290122.rc1530434497@nixpkgs.nixlore.dev>
In-Reply-To: <290122.rc1530118691@nixpkgs.nixlore.dev>
References: <290122@nixpkgs.nixlore.dev> <290122.rc1530118691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290122#discussion_r1530434497
X-GitHub-Login: FriedrichAltheide
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/virtualbox-guest.nix b/nixos/modules/virtualisation/virtualbox-guest.nix
> @@ -67,27 +116,39 @@ in
> [...]
> +    (
> +      mkIf cfg.vmsvga {
> +        systemd.user.services.virtualboxClientVmsvga = mkVirtualBoxUserService "--vmsvga-session";
> +      }
> +    )
> +    (
> +      mkIf cfg.x11 {
> +        services.xserver.videoDrivers = [ "vmware" "virtualbox" "modesetting" ];

I will try to remove these. They are adopted from the current virtual box guest files in master/stable.
