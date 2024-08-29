From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 16:51:07 +0000
Message-ID: <338223.rc1736708184@nixpkgs.nixlore.dev>
In-Reply-To: <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
References: <338223@nixpkgs.nixlore.dev> <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223#discussion_r1736708184
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wayfire/wrapper.nix b/pkgs/applications/window-managers/wayfire/wrapper.nix
> @@ -27,6 +27,6 @@ symlinkJoin {
>      # To prevent builds on hydra
>      hydraPlatforms = [];
>      # prefer wrapper over the package
> -    priority = (wayfire.meta.priority or 0) - 1;
> +    priority = (wayfire.meta.priority or lib.meta.defaultPriority) - 1;

this priority is now 4 instead of -1
