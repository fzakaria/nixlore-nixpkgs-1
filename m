From: "antifuchs" <antifuchs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linkding: init at 1.36.0
Date: Sat, 05 Jul 2025 17:49:20 +0000
Message-ID: <404962.rc2187523439@nixpkgs.nixlore.dev>
In-Reply-To: <404962.patch.17a145512896@nixpkgs.nixlore.dev>
References: <404962@nixpkgs.nixlore.dev> <404962.patch.17a145512896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404962#discussion_r2187523439
X-GitHub-Login: antifuchs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,266 @@
> [...]
> +        (`LD_DISABLE_REQUEST_LOGS` environment variable)[https://linkding.link/options/#ld_disable_request_logs].
> +      '';
> +      type = lib.types.bool;
> +    };
> +  };
> +
> +  config = lib.mkIf config.services.linkding.enable {
> +    systemd.services.linkding = {

There should probably be another service here, `linkding-background-jobs` or something, that runs the background tasks otherwise spawned in bootstrap.sh. Also think this needs some sort of static User, or some clever hack if dynamic users are desired.
