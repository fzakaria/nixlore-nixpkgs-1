From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inflow: init at 1.0.1
Date: Mon, 01 Apr 2024 17:23:54 +0000
Message-ID: <283958.rc1546619381@nixpkgs.nixlore.dev>
In-Reply-To: <283958.rc1546424797@nixpkgs.nixlore.dev>
References: <283958@nixpkgs.nixlore.dev> <283958.rc1546424797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283958#discussion_r1546619381
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/inflow/package.nix b/pkgs/by-name/in/inflow/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "sha256-xKUqkrPwITai8g6U1NiNieAip/AzISgFfFtvR30hLNk=";
> +  };
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    $CXX -Wall -Wpedantic -Wextra -O3 -o inflow inflow.cpp

If you don't mind, what's the reasoning (e.g. are there reproducibility issues)? 

I ask because there seem to be [many](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+-O3&type=code) packages that use `-O3` already.
