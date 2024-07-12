From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gpu-screen-recorder{,-gtk}: Update to unstable-2024-07-05 (+ systemd unit and capabilities)
Date: Fri, 12 Jul 2024 11:52:31 +0000
Message-ID: <324585.rc1675738424@nixpkgs.nixlore.dev>
In-Reply-To: <324585.rc1675592294@nixpkgs.nixlore.dev>
References: <324585@nixpkgs.nixlore.dev> <324585.rc1675592294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324585#discussion_r1675738424
X-GitHub-Login: keenanweaver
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

I'm in favor of setting it enabled as default. It's a big boon of nix modules to 'take care' of these sorts of options. Getting prompted for root when starting a replay is kinda annoying, and when it's resolved by just setting `programs.gpu-screen-recorder.enable` to true, that's really nice. If people just want the binaries, they'd just add the package names to their systemPackages. Maybe you can set a note in the description what it does and any security implication it may have?
