From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent-nox: init
Date: Wed, 04 Sep 2024 15:43:50 +0000
Message-ID: <337109.rc1744033771@nixpkgs.nixlore.dev>
In-Reply-To: <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
References: <337109@nixpkgs.nixlore.dev> <337109.patch.57805cab6449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337109#discussion_r1744033771
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent-nox.nix b/nixos/modules/services/torrent/qbittorrent-nox.nix
> @@ -0,0 +1,106 @@
> [...]
> +        };
> +      };
> +
> +      groups = lib.mkIf (cfg.group == "qbittorrent-nox") {
> +        qbittorrent-nox = { };
> +
> +      };
> +    };

```suggestion
    users = {
      users = lib.mkIf (cfg.user == "qbittorrent") {
        qbittorrent = {
          group = cfg.group;
          isSystemUser = true;
        };
      };

      groups = lib.mkIf (cfg.group == "qbittorrent") {
        qbittorrent = { };
      };
    };
```
