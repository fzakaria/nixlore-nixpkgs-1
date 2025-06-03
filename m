From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] tests.cuda.db: init
Date: Tue, 03 Jun 2025 23:54:42 +0000
Message-ID: <406740.rc2125138355@nixpkgs.nixlore.dev>
In-Reply-To: <406740.rc2124869454@nixpkgs.nixlore.dev>
References: <406740@nixpkgs.nixlore.dev> <406740.rc2124869454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406740#discussion_r2125138355
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/_cuda/db/json.nix b/pkgs/development/cuda-modules/_cuda/db/json.nix
> @@ -0,0 +1,294 @@
> [...]
> +        license =
> +          let
> +            shortNames = lib.concatMapAttrs (
> +              pname: perSystem:
> +              let
> +                shortName = licenseOf pname perSystem;
> +              in
> +              lib.optionalAttrs (shortName != null) { ${shortName} = 1; }

WHOA
