From: "undefined-landmark" <undefined-landmark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Sun, 06 Apr 2025 07:34:38 +0000
Message-ID: <287923.rc2030067342@nixpkgs.nixlore.dev>
In-Reply-To: <287923.rc1934113472@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.rc1934113472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r2030067342
X-GitHub-Login: undefined-landmark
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

Good point. Maybe my message was not worded so well. Your suggestion is good. I agree with the merging at the module level. This should work. Just the 

> Also, I'd like to set Preferences.WebUI.UseUPnP = false; as a default

part is not really feasible at the moment. Because it would force people to declare everything via the declarative way.
