From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weylus: unstable-2022-06-07 -> 0.11.4-unstable-2025-02-24; modernize derivation; move to by-name
Date: Wed, 26 Mar 2025 19:29:28 +0000
Message-ID: <391603.rc2014869209@nixpkgs.nixlore.dev>
In-Reply-To: <391603.rc2013563263@nixpkgs.nixlore.dev>
References: <391603@nixpkgs.nixlore.dev> <391603.rc2013563263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391603#discussion_r2014869209
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/weylus/default.nix b/pkgs/applications/graphics/weylus/default.nix
> @@ -1,121 +1,114 @@
> [...]
> -    mainProgram = "weylus";
>      homepage = "https://github.com/H-M-H/Weylus";
> -    license = with licenses; [ agpl3Only ];
> -    maintainers = with maintainers; [ lom ];
> +    license = with lib.licenses; [ agpl3Only ];
> +    mainProgram = "weylus";
> +    maintainers = with lib.maintainers; [ lom ];
> +    platforms = lib.platforms.linux;

Upstream does have darwin support.[^1] If the Nix pkg is broken, it should be marked as such. This encourages other contributors (maybe not for this package), try to unbreak the build.

[^1]: https://github.com/H-M-H/Weylus/blob/5202806798ccca67c24da52ba51ee50b973b7089/Readme.md#macos
