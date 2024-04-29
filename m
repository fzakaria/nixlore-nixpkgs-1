From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] overwitch, nixos/overwitch: init at 1.0
Date: Mon, 29 Apr 2024 23:49:15 +0000
Message-ID: <269278.rc1583946213@nixpkgs.nixlore.dev>
In-Reply-To: <269278.patch.511d865ec744@nixpkgs.nixlore.dev>
References: <269278@nixpkgs.nixlore.dev> <269278.patch.511d865ec744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269278#discussion_r1583946213
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/overwitch.nix b/nixos/modules/programs/overwitch.nix
> @@ -0,0 +1,35 @@
> [...]
> +  cfg = config.programs.overwitch;
> +
> +  overwitch = cfg.package.override {
> +    withGui = cfg.gui.enable;
> +  };
> +in {
> +  options.programs.overwitch = {
> +    enable = mkEnableOption (lib.mdDoc "Install overwitch and add the necessary udev and hwdb rules.");

`lib.mdDoc` should no longer be necessary, see e.g. #300735

Also, you are using `mkEnableOption` so you may want to be mindful of [the way the string will be formatted](https://github.com/NixOS/nixpkgs/blob/468356287fe4ce68f58fa5cf16e8ed6fc40a1a7f/lib/options.nix#L105). This will read as `"Whether to enable Install overwitch and add the necessary udev and hwdb rules.."`
