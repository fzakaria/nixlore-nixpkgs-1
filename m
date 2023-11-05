From: "yliceee" <yliceee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Sun, 05 Nov 2023 21:43:20 +0000
Message-ID: <265056.rc1382655016@nixpkgs.nixlore.dev>
In-Reply-To: <265056.rc1382492813@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.rc1382492813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1382655016
X-GitHub-Login: yliceee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/mouse-actions.nix b/nixos/modules/programs/mouse-actions.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +let
> +  cfg = config.programs.mouse-actions;
> +in
> +  {
> +    options.programs.mouse-actions = {
> +      enable = mkEnableOption (lib.mdDoc ''
> +        Enable mouse-actions, which adds the user to `plugdev` and `input` groups.

Right. I think a simple approach is to add a few udev rules and then include them in the module like [glasgow](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/nixos/modules/hardware/glasgow.nix). I've pushed my first attempt at that, it seems to be working.
