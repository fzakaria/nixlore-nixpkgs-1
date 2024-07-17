From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Wed, 17 Jul 2024 01:20:53 +0000
Message-ID: <326372.rc1680243194@nixpkgs.nixlore.dev>
In-Reply-To: <326372.rc1679241830@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.rc1679241830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1680243194
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,263 @@
> [...]
> +      "--libreoffice-max-queue-size=${toString cfg.libreoffice.maxQueueSize}"
> +    ]
> +    ++ optionals (cfg.libreoffice.autoStart) [ "--libreoffice-auto-start" ]
> +    ++ optionals (cfg.libreoffice.disableRoutes) [ "--libreoffice-disable-routes" ]
> +    ++ optionals (cfg.pdfEngines != null) [
> +      "--pdfengines-engines=${lib.concatStringsSep "," cfg.pdfEngines}"
> +    ]
> +    ++ optionals (cfg.logLevel != "info") [ "--log-level=${cfg.logLevel}" ];

> but what speaks against setting those settings explicitly all the time like?:

Honestly it's just a personal preference that if they're default then don't add them(I think it makes the command line look a bit nicer, but I guess there's no reason to not add them. The only ones I won't add by default are the boolean flags, as those will change from the default configuration.
