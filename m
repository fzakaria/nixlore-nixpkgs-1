From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use a consistent meta.priority default
Date: Thu, 29 Aug 2024 16:51:58 +0000
Message-ID: <338223.rc1736710801@nixpkgs.nixlore.dev>
In-Reply-To: <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
References: <338223@nixpkgs.nixlore.dev> <338223.patch.ae92f312bf0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338223#discussion_r1736710801
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix b/pkgs/desktops/lomiri/applications/lomiri-system-settings/wrapper.nix
> @@ -65,6 +65,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>  
>    meta = lomiri-system-settings-unwrapped.meta // {
>      description = "System Settings application for Lomiri (wrapped)";
> -    priority = (lomiri-system-settings-unwrapped.meta.priority or 0) - 1;
> +    priority = (lomiri-system-settings-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;

this priority is now 4 instead of -1
