From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpu-screen-recorder{,-gtk}: Update to unstable-2024-07-05 (+ systemd unit and capabilities)
Date: Fri, 12 Jul 2024 19:35:20 +0000
Message-ID: <324585.rc1676380171@nixpkgs.nixlore.dev>
In-Reply-To: <324585.rc1675592294@nixpkgs.nixlore.dev>
References: <324585@nixpkgs.nixlore.dev> <324585.rc1675592294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324585#discussion_r1676380171
X-GitHub-Login: timschumi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/gpu-screen-recorder.nix b/nixos/modules/programs/gpu-screen-recorder.nix
> @@ -0,0 +1,43 @@
> [...]
> +  options = {
> +
> +    programs.gpu-screen-recorder = {
> +      package = lib.mkPackageOption pkgs "gpu-screen-recorder" {};
> +
> +      wrapCapabilities = lib.mkOption {
> +        type = lib.types.bool;
> +        default = false;

Updated the option name to `.enable` (and updated the option description accordingly), if flashrom does this then we can't be too far off.
