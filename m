From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/deluge: fix package reference
Date: Thu, 28 Nov 2024 14:49:48 +0000
Message-ID: <359841.rc1862330767@nixpkgs.nixlore.dev>
In-Reply-To: <359841.patch.34cca77d01ba@nixpkgs.nixlore.dev>
References: <359841@nixpkgs.nixlore.dev> <359841.patch.34cca77d01ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359841#discussion_r1862330767
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/deluge.nix b/nixos/modules/services/torrent/deluge.nix
> @@ -147,7 +146,7 @@ in {
>            '';
>          };
>  
> -        package = mkPackageOption pkgs "deluge-2_x" { };
> +        package = mkPackageOption pkgs "deluge" { };

IMO the description would read slightly better with:

```suggestion
        package = mkPackageOption pkgs "Deluge" { default = "deluge"; };
```
