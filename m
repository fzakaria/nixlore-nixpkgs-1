From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 18:29:09 +0000
Message-ID: <338223.rc1736893698@nixpkgs.nixlore.dev>
In-Reply-To: <338223.rc1736710248@nixpkgs.nixlore.dev>
References: <338223@nixpkgs.nixlore.dev> <338223.rc1736710248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223#discussion_r1736893698
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/powerline-symbols/default.nix b/pkgs/data/fonts/powerline-symbols/default.nix
> @@ -5,7 +5,7 @@ let
>  in runCommand "powerline-symbols-${version}" {
>    meta = {
>      inherit (powerline.meta) license;
> -    priority = (powerline.meta.priority or 0) + 1;
> +    priority = (powerline.meta.priority or lib.meta.defaultPriority) + 1;

Okay, so it looks like this is the one change that might break stuff. Do we think this was just meant to be `- 1`, or is it intentional and we’re fixing it?
