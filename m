From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Tue, 26 Mar 2024 21:48:53 +0000
Message-ID: <296718.rc1540150720@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1540150720
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +with lib;
> +
> +let
> +  cfg = config.services.mautrix-meta;
> +  fullDataDir = "/var/lib/${cfg.dataDir}";
> +  relativeDataDir = cfg.dataDir;
> +  pkg = cfg.package;
> +  registrationFile = "${fullDataDir}/meta-registration.yaml";

Personal preference but I like the approach that I took in maturix-facebook more. It stores the registration data as a data that the user passes to synapse. (Personally I use a nixops style `deployment.keys`). This solves a number of problems.

1. Removes the weird setup dace of generating this file the first time.
2. Removes a circular dependency between the appservice and synapse.
3. Avoids a permission issue this module has where synapse can't access this file.
4. Removes the need for a writable settings file. (Other than substitutions I guess, but that can be handled other ways, it just seems like a hack to keep secrets out of the nix store but it just moves the problem from the config to the env file.)

https://github.com/NixOS/nixpkgs/blob/8ab9a91a1a26752572d2147933caf8ab6faa5f3f/nixos/modules/services/matrix/mautrix-facebook.nix#L172-L196

I think the main downside is that we generate the data instead of the appservice. But given that the current module never updates the file anyways that doesn't seem like a major problem (And I much appreciate being able to update this file via Nix).
