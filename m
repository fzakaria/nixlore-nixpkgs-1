From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosModules.Ceph: Fix Mon
Date: Fri, 06 Dec 2024 16:10:54 +0000
Message-ID: <353763.rc1873612073@nixpkgs.nixlore.dev>
In-Reply-To: <353763.patch.3a59719bbde6@nixpkgs.nixlore.dev>
References: <353763@nixpkgs.nixlore.dev> <353763.patch.3a59719bbde6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353763#discussion_r1873612073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/network-filesystems/ceph.nix b/nixos/modules/services/network-filesystems/ceph.nix
> @@ -230,8 +230,15 @@ in
>        };
>        package = lib.mkPackageOption pkgs "ceph" { };
>        extraConfig = lib.mkOption {
> -        type = with lib.types; attrsOf str;
> +        type = with lib.types; attrsOf (attrsOf str);

Can we change this to submodule? otherwise it merged really bad in the module system
