From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 16:51:00 +0000
Message-ID: <338223.rc1736707835@nixpkgs.nixlore.dev>
In-Reply-To: <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
References: <338223@nixpkgs.nixlore.dev> <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223#discussion_r1736707835
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/wrapper.nix b/pkgs/applications/networking/browsers/firefox/wrapper.nix
> @@ -421,7 +421,7 @@ let
>          inherit (browser.meta) description;
>          mainProgram = launcherName;
>          hydraPlatforms = [];
> -        priority = (browser.meta.priority or 0) - 1; # prefer wrapper over the package
> +        priority = (browser.meta.priority or lib.meta.defaultPriority) - 1; # prefer wrapper over the package

this priority is now 4 instead of -1
