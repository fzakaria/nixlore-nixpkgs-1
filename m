From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Tue, 03 Sep 2024 21:33:49 +0000
Message-ID: <332699.rc1742718797@nixpkgs.nixlore.dev>
In-Reply-To: <332699.r2278539735@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.r2278539735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1742718797
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/taler/exchange.nix b/nixos/modules/services/taler/exchange.nix
> @@ -0,0 +1,184 @@
> [...]
> +  ];
> +  services = servicesDB ++ servicesNoDB;
> +  dbName = "taler-exchange-httpd";
> +  # taler-exchange needs a runtime dir shared between the taler services. Crypto
> +  # helpers put their sockets here for instance and the httpd connects to them.
> +  runtimeDir = "/run/taler-system-runtime/";
> +  talerEnabled = config.services.taler.enable;
> +  inherit (config.services.taler) configFile;

This is only used once, please inline it
