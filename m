From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] netbox: 3.7.8 -> 4.1.3
Date: Tue, 22 Oct 2024 23:23:01 +0000
Message-ID: <331750.rc1811556750@nixpkgs.nixlore.dev>
In-Reply-To: <331750.patch.4409a8d78f6c@nixpkgs.nixlore.dev>
References: <331750@nixpkgs.nixlore.dev> <331750.patch.4409a8d78f6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331750#discussion_r1811556750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/netbox.nix b/nixos/modules/services/web-apps/netbox.nix
> @@ -75,15 +75,19 @@ in {
> [...]
> +        then pkgs.netbox_4_1
> +        else if lib.versionAtLeast config.system.stateVersion "24.05"
>          then pkgs.netbox_3_7
>          else if lib.versionAtLeast config.system.stateVersion "23.11"
>          then pkgs.netbox_3_6
>          else if lib.versionAtLeast config.system.stateVersion "23.05"
>          then pkgs.netbox_3_5
>          else pkgs.netbox_3_3;

```suggestion
        else pkgs.netbox_3_6;
```
