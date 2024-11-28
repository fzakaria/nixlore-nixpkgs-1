From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpvScripts.mpv-image-viewer: init at 0-unstable-2023-03-03
Date: Thu, 28 Nov 2024 20:17:54 +0000
Message-ID: <347323.rc1862657203@nixpkgs.nixlore.dev>
In-Reply-To: <347323.patch.06cc9e73094a@nixpkgs.nixlore.dev>
References: <347323@nixpkgs.nixlore.dev> <347323.patch.06cc9e73094a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347323#discussion_r1862657203
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix b/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
> @@ -0,0 +1,52 @@
> +{
> +  buildLua,
> +  fetchFromGitHub,
> +  lib,
> +  newScope,
> +  unstableGitUpdater,
> +}:
> +lib.makeScope newScope (

FWIW, this doesn't need to be a scope at all, since you aren't using the scope's `callPackage` function.
