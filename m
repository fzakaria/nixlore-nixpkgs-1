From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-image-viewer: init at 0-unstable-2023-03-03
Date: Wed, 27 Nov 2024 16:31:39 +0000
Message-ID: <347323.rc1860963396@nixpkgs.nixlore.dev>
In-Reply-To: <347323.r2465511200@nixpkgs.nixlore.dev>
References: <347323@nixpkgs.nixlore.dev> <347323.r2465511200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347323#discussion_r1860963396
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/default.nix b/pkgs/applications/video/mpv/scripts/default.nix
> @@ -112,6 +113,7 @@ let
>        mpris = callPackage ./mpris.nix { };
>        mpv-cheatsheet = callPackage ./mpv-cheatsheet.nix { };
>        mpv-discord = callPackage ./mpv-discord.nix { };
> +      mpv-image-viewer = recurseIntoAttrs (callPackage ./mpv-image-viewer.nix { });

Sorry, I just realised the current `addTests` function doesn't take `recurseIntoAttrs` into account, so the generic tests aren't getting added to the new drvs.

I'll be fixing that right away, so I can run the generic tests before merging your PR.
