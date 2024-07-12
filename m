From: "timschumi" <timschumi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpu-screen-recorder{,-gtk}: Update to unstable-2024-07-05 (+ systemd unit and capabilities)
Date: Fri, 12 Jul 2024 09:56:37 +0000
Message-ID: <324585.rc1675617184@nixpkgs.nixlore.dev>
In-Reply-To: <324585.rc1675592294@nixpkgs.nixlore.dev>
References: <324585@nixpkgs.nixlore.dev> <324585.rc1675592294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324585#discussion_r1675617184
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

I wouldn't dare to impose automatically generating these wrappers on anyone who is just loading the program module definition and doesn't actually use gpu-screen-recorder (do note that we don't have an `enable` option here, as it would be unclear whether it just installs the package or actually starts the included background service).

Unless you are asking why I haven't put the "generating wrappers" part into `pkgs/...`, in which case the answer would be "I couldn't figure out how".
