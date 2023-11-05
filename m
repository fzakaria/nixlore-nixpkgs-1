From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mouse-actions: init at 0.4.4
Date: Sun, 05 Nov 2023 02:07:33 +0000
Message-ID: <265056.rc1382492813@nixpkgs.nixlore.dev>
In-Reply-To: <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
References: <265056@nixpkgs.nixlore.dev> <265056.patch.28614f6861af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265056#discussion_r1382492813
X-GitHub-Login: h7x4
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

I don't think this is possible, because the module cannot by itself know what user it needs to add to these groups. You could either add it as an option (something like `programs.mouse-actions.users = [ ]`) or just ensure `groups.plugdev` exists like some other modules do (e.g. hackrf, minipro, ...)
