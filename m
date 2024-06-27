From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/radicle: init services
Date: Thu, 27 Jun 2024 20:23:50 +0000
Message-ID: <314440.rc1657776404@nixpkgs.nixlore.dev>
In-Reply-To: <314440.rc1656955890@nixpkgs.nixlore.dev>
References: <314440@nixpkgs.nixlore.dev> <314440.rc1656955890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314440#discussion_r1657776404
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/radicle-node/package.nix b/pkgs/by-name/ra/radicle-node/package.nix
> @@ -86,6 +88,25 @@
> [...]
> +        checkConfig-failure =
> +          let host = nixos {
> +              services.radicle.settings = {
> +                node.alias = null;
> +              };
> +            };
> +          in
> +          testers.testBuildFailure host.config.services.radicle.configFile;

- [X] Remove `host` intermediate binding.
