From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlandPlugins.hy3: 0.47.0-1 -> hl0.48.0
Date: Tue, 01 Apr 2025 16:54:22 +0000
Message-ID: <395130.rc2023230778@nixpkgs.nixlore.dev>
In-Reply-To: <395130.rc2023174957@nixpkgs.nixlore.dev>
References: <395130@nixpkgs.nixlore.dev> <395130.rc2023174957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395130#discussion_r2023230778
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix b/pkgs/applications/window-managers/hyprwm/hyprland-plugins/hy3.nix
> @@ -8,13 +8,13 @@
>  }:
>  mkHyprlandPlugin hyprland rec {
>    pluginName = "hy3";
> -  version = "0.47.0-1";
> +  version = "hl0.48.0";

Maybe something like this? (not tested)

`passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=hl(.*)" ]; };`
