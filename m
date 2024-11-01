From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/taler: init module
Date: Fri, 01 Nov 2024 11:42:57 +0000
Message-ID: <332699.rc1825729642@nixpkgs.nixlore.dev>
In-Reply-To: <332699.rc1825228701@nixpkgs.nixlore.dev>
References: <332699@nixpkgs.nixlore.dev> <332699.rc1825228701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332699#discussion_r1825729642
X-GitHub-Login: eljamm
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

Yeah, I think this might be necessary, unless there is a way to give permissions across databases.
