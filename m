From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Thu, 31 Oct 2024 22:05:31 +0000
Message-ID: <332699.rc1825228701@nixpkgs.nixlore.dev>
In-Reply-To: <332699@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825228701
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/libeufin/common.nix b/nixos/modules/services/libeufin/common.nix
> @@ -0,0 +1,161 @@
> [...]
> +
> +      isNexus = libeufinComponent == "nexus";
> +
> +      # get database name from config
> +      # TODO: should this always be the same db? In which case, should this be an option directly under `services.libeufin`?
> +      dbName =
> +        lib.removePrefix "postgresql:///"
> +          cfg.settings."libeufin-${libeufinComponent}db-postgres".CONFIG;

I'll just leave a comment here, to mark it as a point of discussion. If `nexus` and `bank` always uses the same database url and credentials, should we configure it directly under `services.libeufin`?
