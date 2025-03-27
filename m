From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weylus: unstable-2022-06-07 -> 0.11.4-unstable-2025-02-24; modernize derivation; move to by-name
Date: Thu, 27 Mar 2025 12:31:28 +0000
Message-ID: <391603.rc2016475912@nixpkgs.nixlore.dev>
In-Reply-To: <391603.rc2013563263@nixpkgs.nixlore.dev>
References: <391603@nixpkgs.nixlore.dev> <391603.rc2013563263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391603#discussion_r2016475912
X-GitHub-Login: emilazy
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

Removing the obsolete framework deps is correct though, see the Nixpkgs manual platform support section.
