From: "Martin-Joe" <Martin-Joe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filebrowser: add user and group options
Date: Sat, 31 May 2025 13:44:41 +0000
Message-ID: <412653.rc2117867091@nixpkgs.nixlore.dev>
In-Reply-To: <412653.rc2117791953@nixpkgs.nixlore.dev>
References: <412653@nixpkgs.nixlore.dev> <412653.rc2117791953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412653#discussion_r2117867091
X-GitHub-Login: Martin-Joe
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

According to the [docs](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=) it seems like systemd will give the correct permissions.

> ... If the specified directories already exist and their owning user or group do not match the configured ones, all files and directories below the specified directories as well as the directories themselves will have their file ownership recursively changed to match what is configured. ...

But maybe i should add the cache to the tmpfiles rules anyway?
