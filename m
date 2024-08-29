From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 16:51:25 +0000
Message-ID: <338223.rc1736709045@nixpkgs.nixlore.dev>
In-Reply-To: <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
References: <338223@nixpkgs.nixlore.dev> <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223#discussion_r1736709045
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/buildenv/default.nix b/pkgs/build-support/buildenv/default.nix
> @@ -68,7 +68,7 @@ runCommand name
>          # Add any extra outputs specified by the caller of `buildEnv`.
>          ++ lib.filter (p: p!=null)
>            (builtins.map (outName: drv.${outName} or null) extraOutputsToInstall);
> -      priority = drv.meta.priority or 5;
> +      priority = drv.meta.priority or lib.meta.defaultPriority;

This priority remains the same
