From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] {nixos/gpu-screen-recorder,gpu-screen-recorder{-,gtk}}: update to 4.1.11, remove `cap_sys_nice`
Date: Thu, 24 Oct 2024 13:14:05 +0000
Message-ID: <339874.rc1814969566@nixpkgs.nixlore.dev>
In-Reply-To: <339874.rc1814899722@nixpkgs.nixlore.dev>
References: <339874@nixpkgs.nixlore.dev> <339874.rc1814899722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339874#discussion_r1814969566
X-GitHub-Login: 4evy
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

For `capabilities` it's handled by https://github.com/DontEatOreo/nixpkgs/blob/04a6068c182cbcd17d530395c571a0d6b81dfcdd/nixos/modules/programs/gpu-screen-recorder.nix#L34

For `systemd`, originally the PR was going to provide a declarative solution to `systemd`, but I decided to leave it for another PR as I didn't want to delay this PR any further and needed more time to think about the declarative approach for the `systemd` feature
