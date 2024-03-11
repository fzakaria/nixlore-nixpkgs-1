From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] incus : Added openvswitch integration to incus service
Date: Mon, 11 Mar 2024 12:29:23 +0000
Message-ID: <294754.rc1519637632@nixpkgs.nixlore.dev>
In-Reply-To: <294754.patch.701fcd7982b6@nixpkgs.nixlore.dev>
References: <294754@nixpkgs.nixlore.dev> <294754.patch.701fcd7982b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294754#discussion_r1519637632
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
> @@ -164,19 +164,24 @@ in
> [...]
> +      ]
> +        ++ lib.optional config.virtualisation.vswitch.enable "ovs-vswitchd.service";
> +
>        wants = [
>          "network-online.target"
>        ];
>  
>        path = lib.mkIf config.boot.zfs.enabled [

```suggestion
      path = lib.optional config.boot.zfs.enabled [
```
