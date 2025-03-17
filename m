From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/firezone: init module and packages
Date: Mon, 17 Mar 2025 15:47:41 +0000
Message-ID: <374647.rc1999070121@nixpkgs.nixlore.dev>
In-Reply-To: <374647.patch.6c888f49110b@nixpkgs.nixlore.dev>
References: <374647@nixpkgs.nixlore.dev> <374647.patch.6c888f49110b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374647#discussion_r1999070121
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firezone/server.nix b/nixos/modules/services/networking/firezone/server.nix
> @@ -0,0 +1,1210 @@
> [...]
> +        {option}`services.firezone.server.settings`. Refer to the settings
> +        option for more information regarding the actual variables and how
> +        filtering rules are applied for each component.
> +      '';
> +      type = types.submodule {
> +        freeformType = types.attrsOf types.path;
> +        options = {
> +          RELEASE_COOKIE = mkOption {

Since these are paths, it would be clearer to suffix with `_FILE`. Or are they directly read by firezone itself?
