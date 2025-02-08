From: "js6pak" <js6pak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gpu-screen-recorder{,-gtk}: add passthru.updateScript, update
Date: Sat, 08 Feb 2025 19:15:09 +0000
Message-ID: <367552.rc1947932180@nixpkgs.nixlore.dev>
In-Reply-To: <367552.rc1947894088@nixpkgs.nixlore.dev>
References: <367552@nixpkgs.nixlore.dev> <367552.rc1947894088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367552#discussion_r1947932180
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix b/pkgs/by-name/gp/gpu-screen-recorder-gtk/package.nix
> @@ -19,19 +19,19 @@
>    wayland,
>    wrapGAppsHook3,
>    wrapperDir ? "/run/wrappers/bin",
> +  gitUpdater,
>  }:
>  
> -stdenv.mkDerivation (finalAttrs: {
> +stdenv.mkDerivation rec {

Using `finalAttrs` instead of `rec` for `version` here would lead to #310373. I don't think there is a consensus on the best solution, but `rec` works fine here.
