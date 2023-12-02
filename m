From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] passmark-performancetest: init at 11.0.1002
Date: Sat, 02 Dec 2023 17:10:27 +0000
Message-ID: <261158.rc1412840652@nixpkgs.nixlore.dev>
In-Reply-To: <261158@nixpkgs.nixlore.dev>
References: <261158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261158#discussion_r1412840652
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/passmark-performancetest/default.nix b/pkgs/tools/misc/passmark-performancetest/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    };
> +  };
> +in
> +stdenv.mkDerivation rec {
> +  inherit version;
> +  pname = "passmark-performancetest";
> +
> +  src = fetchurl (sources.${stdenv.system});

This is missing an or otherwise eval on other platforms fails with a syntax error.
