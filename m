From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] influxdb-cxx: init at 0.7.2
Date: Thu, 22 Feb 2024 20:33:46 +0000
Message-ID: <283265.rc1499903681@nixpkgs.nixlore.dev>
In-Reply-To: <283265.patch.d345c18c3899@nixpkgs.nixlore.dev>
References: <283265@nixpkgs.nixlore.dev> <283265.patch.d345c18c3899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283265#discussion_r1499903681
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/influxdb-cxx/package.nix b/pkgs/by-name/in/influxdb-cxx/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    ++ lib.optionals finalAttrs.doCheck [ catch2_3 trompeloeil ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "INFLUXCXX_TESTING" finalAttrs.doCheck)
> +    (lib.cmakeFeature "CMAKE_CTEST_ARGUMENTS" "-E;BoostSupportTest") # requires network access
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isGNU "-Wno-error=stringop-overflow";

We should just patch out Werror https://github.com/offa/influxdb-cxx/blob/ab3da2974457be9f55e9e429dc864563eeed6cbd/CMakeLists.txt#L38 to make this less maintenance heavy
