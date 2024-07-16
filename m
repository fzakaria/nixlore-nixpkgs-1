From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Tue, 16 Jul 2024 11:40:40 +0000
Message-ID: <326372.rc1679241830@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1679241830
X-GitHub-Login: SuperSandro2000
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

eg

```suggestion
    ++ optional (cfg.logLevel != "info") "--log-level=${cfg.logLevel}";
```


but what speaks against setting those settings explicitly all the time like?:

```suggestion
    ++ [ "--log-level=${cfg.logLevel}" ];
```

and then ofcourse combine them into one list
