From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akku: Add akkuPackages, introduce deps.toml
Date: Fri, 05 Jul 2024 08:54:44 +0000
Message-ID: <288691.rc1666536833@nixpkgs.nixlore.dev>
In-Reply-To: <288691.rc1666443878@nixpkgs.nixlore.dev>
References: <288691@nixpkgs.nixlore.dev> <288691.rc1666443878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288691#discussion_r1666536833
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
> @@ -0,0 +1,135 @@
> [...]
> +    extras: pkg: old:
> +    { propagatedBuildInputs = old.propagatedBuildInputs ++ extras; };
> +  broken = lib.addMetaAttrs { broken = true; };
> +  skipTests = pkg: old: { doCheck = false; };
> +  # debugging
> +  showLibs = pkg: old: { preCheck = "echo $CHEZSCHEMELIBDIRS"; };
> +  runTests = pkgs: old: { doCheck = true; };
> +  brokenOnAarch64Darwin = pkgs: old: { broken = stdenv.isDarwin && stdenv.isAarch64; };

In that case we should rather use `lib.addMetaAttrs { broken = stdenv.isDarwin && stdenv.isAarch64; }`
