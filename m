From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bezier: init at 2024.6.20
Date: Wed, 09 Apr 2025 20:53:56 +0000
Message-ID: <396039.rc2036128139@nixpkgs.nixlore.dev>
In-Reply-To: <396039.rc2036104468@nixpkgs.nixlore.dev>
References: <396039@nixpkgs.nixlore.dev> <396039.rc2036104468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396039#discussion_r2036128139
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bezier/default.nix b/pkgs/development/python-modules/bezier/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  dependencies = [ numpy ];
> +
> +  env.BEZIER_INSTALL_PREFIX = stdenv.mkDerivation {
> +    name = "bezier-fortran-extension";
> +    inherit version;
> +
> +    src = "${src}/src/fortran";

Yes, inherit src and use `${src.pname}/src/fortran` for the `sourceRoot`.
