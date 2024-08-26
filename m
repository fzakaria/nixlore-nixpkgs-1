From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Mon, 26 Aug 2024 18:54:50 +0000
Message-ID: <337109.rc1731674364@nixpkgs.nixlore.dev>
In-Reply-To: <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1731674364
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,124 @@
> [...]
> +    };
> +
> +    package = lib.mkOption {
> +      type = lib.types.package;
> +      default = pkgs.qbittorrent-nox;
> +      defaultText = lib.literalExpression "pkgs.qbittorrent-nox";
> +      description = "The qBittorrent-nox package to use.";
> +    };

```suggestion
    package = lib.mkPackageOption pkgs "qbittorrent-nox" { };
```
