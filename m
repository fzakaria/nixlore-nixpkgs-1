From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qbittorrent: init
Date: Thu, 16 May 2024 16:21:09 +0000
Message-ID: <287923.rc1603680567@nixpkgs.nixlore.dev>
In-Reply-To: <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
References: <287923@nixpkgs.nixlore.dev> <287923.patch.84d174e31287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287923#discussion_r1603680567
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/torrent/qbittorrent.nix b/nixos/modules/services/torrent/qbittorrent.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +    openFirewall = mkOption {
> +      default = false;
> +      description = "Opens the default webport and if defined the serverConfig's set ports.";
> +    };
> +
> +    webuiPort = mkOption {
> +      type = int;

```suggestion
      type = port;
```

I think this should also have a default value, following upstream default values.
