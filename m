From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Create qbittorrent-nox service
Date: Mon, 29 Jan 2024 15:58:47 +0000
Message-ID: <279716.rc1469814839@nixpkgs.nixlore.dev>
In-Reply-To: <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
References: <279716@nixpkgs.nixlore.dev> <279716.patch.793e45463a62@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279716#discussion_r1469814839
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,141 @@
> [...]
> +          type = types.str;
> +          default = "qbittorrent";
> +          description = lib.mdDoc ''
> +            Group under which qbittorrent-nox runs.
> +          '';
> +        };
> +
> +        package = mkPackageOption pkgs "qbittorrent-nox" { };

We usually put the `package` option after `enable`.

```suggestion
        package = mkPackageOption pkgs "qBittorent" { default = [ "qbittorent-nox" ]; };
```
