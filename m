From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Thu, 11 Jul 2024 20:36:48 +0000
Message-ID: <326372.rc1674664430@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1674664430
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,224 @@
> [...]
> +      "--libreoffice-max-queue-size=${toString cfg.libreoffice.maxQueueSize}"
> +    ]
> +    ++ optionals (cfg.libreoffice.autoStart) [ "--libreoffice-auto-start" ]
> +    ++ optionals (cfg.libreoffice.disableRoutes) [ "--libreoffice-disable-routes" ]
> +    ++ optionals (cfg.pdfEngines != null) [
> +      "--pdfengines-engines=${lib.concatStringsSep "," cfg.pdfEngines}"
> +    ]
> +    ++ optionals (cfg.logLevel != "info") [ "--log-level=${cfg.logLevel}" ];

nit: `lib.optional` could be used instead for all of these
