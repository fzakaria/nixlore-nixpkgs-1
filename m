From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Wed, 29 Jan 2025 15:34:27 +0000
Message-ID: <287923.rc1934113472@nixpkgs.nixlore.dev>
In-Reply-To: <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1934113472
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,219 @@
> [...]
> +      default = null;
> +      type = nullOr port;
> +      description = "the port passed to qbittorrent via `--torrenting-port`";
> +    };
> +
> +    serverConfig = mkOption {
> +      default = null;
> +      type = unspecified;

This is to ensure merge would work correctly, but that we can also set some defaults; see https://nixos.org/manual/nixos/unstable/#sec-freeform-modules.

Also, I'd like to set `Preferences.WebUI.UseUPnP = false;` as a default, as this would [avoid unnecessary exposure](https://github.com/qbittorrent/qBittorrent/issues/18731) by default.

```suggestion
      type = submodule {
        freeformType = attrsOf (attrsOf anything);
        options.Preferences.WebUI.UseUPnP = mkEnableOption "UPnP for access to the qbittorrent WebUI";
      };
```
