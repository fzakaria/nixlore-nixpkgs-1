From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vintagestory: init at 1.20.11
Date: Wed, 25 Jun 2025 19:20:32 +0000
Message-ID: <414845.rc2167449182@nixpkgs.nixlore.dev>
In-Reply-To: <414845.patch.e29d673ab226@nixpkgs.nixlore.dev>
References: <414845@nixpkgs.nixlore.dev> <414845.patch.e29d673ab226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414845#discussion_r2167449182
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/games/vintagestory.nix b/nixos/modules/services/games/vintagestory.nix
> @@ -0,0 +1,130 @@
> [...]
> +    extraFlags = lib.mkOption {
> +      description = "Extra flags to pass to the server";
> +      default = [ ];
> +      type = with lib.types; listOf str;
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {

By the way, should I include the `cfg.package` in `environment.systemPackages` for easy access to the `vintagestory-server` binary? (and by occasion also `vintagestory` itself)
