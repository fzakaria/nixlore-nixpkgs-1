From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moq-relay: init at v0.6.2
Date: Tue, 17 Sep 2024 19:02:43 +0000
Message-ID: <342442.rc1763751876@nixpkgs.nixlore.dev>
In-Reply-To: <342442.patch.5ba79098f025@nixpkgs.nixlore.dev>
References: <342442@nixpkgs.nixlore.dev> <342442.patch.5ba79098f025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342442#discussion_r1763751876
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/video/moq-relay.nix b/nixos/modules/services/video/moq-relay.nix
> @@ -0,0 +1,46 @@
> [...]
> +    };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.services.moq-relay = {
> +      description = "Media over QUIC relay server";
> +      path = [ pkgs.moq-relay ];
> +      script = ''

use `ExecStart` instead
