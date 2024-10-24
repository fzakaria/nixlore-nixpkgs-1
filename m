From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Thu, 24 Oct 2024 12:39:16 +0000
Message-ID: <339874.rc1814899722@nixpkgs.nixlore.dev>
In-Reply-To: <339874.patch.9affa2c17d26@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.patch.9affa2c17d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1814899722
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/default.nix b/pkgs/applications/video/gpu-screen-recorder/default.nix
> @@ -52,30 +58,35 @@ stdenv.mkDerivation {
> [...]
> -
> -    # Capabilities are handled by security.wrappers if possible.
> -    "-Dcapabilities=false"
> +    # Enable Wayland support
> +    (lib.mesonBool "portal" true)
> +    # Handle by the module
> +    (lib.mesonBool "capabilities" false)
> +    (lib.mesonBool "systemd" false)

> Handled by the module

Uh, where?
