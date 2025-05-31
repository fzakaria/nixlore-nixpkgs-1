From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: add user and group options
Date: Sat, 31 May 2025 12:38:20 +0000
Message-ID: <412653.rc2117791953@nixpkgs.nixlore.dev>
In-Reply-To: <412653.patch.c7ddf0b314ca@nixpkgs.nixlore.dev>
References: <412653@nixpkgs.nixlore.dev> <412653.patch.c7ddf0b314ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412653#discussion_r2117791953
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/filebrowser.nix b/nixos/modules/services/web-apps/filebrowser.nix
> @@ -96,7 +108,9 @@ in
>            CacheDirectory = "filebrowser";
>            WorkingDirectory = cfg.settings.root;
>  
> -          DynamicUser = true;
> +          User = cfg.user;
> +          Group = cfg.group;
> +          UMask = "0077";

Does this change apply correctly if the cache/state directory already exist?

I see some tmpfiles rules for the data directory, but what about the cache directory? Does systemd automatically give it the right permissions?
