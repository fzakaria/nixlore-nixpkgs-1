From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.hiprand: init at 6.0.2
Date: Sun, 24 Mar 2024 00:33:30 +0000
Message-ID: <298451.rc1536713959@nixpkgs.nixlore.dev>
In-Reply-To: <298451.patch.f528df9f3763@nixpkgs.nixlore.dev>
References: <298451@nixpkgs.nixlore.dev> <298451.patch.f528df9f3763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298451#discussion_r1536713959
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/rocm-modules/6/hiprand/default.nix b/pkgs/development/rocm-modules/6/hiprand/default.nix
> @@ -0,0 +1,76 @@
> [...]
> +    "-DCMAKE_INSTALL_INCLUDEDIR=include"
> +  ] ++ lib.optionals (gpuTargets != [ ]) [
> +    "-DAMDGPU_TARGETS=${lib.concatStringsSep ";" gpuTargets}"
> +  ] ++ lib.optionals buildTests [
> +    "-DBUILD_TEST=ON"
> +  ];
> +
> +  postInstall = lib.optionalString buildTests ''

Comparing the output produced by `rocmPackages_5.hiprand` and `rocmPackages.hiprand`, it looks like 5.7 has the rocrand lib and the rocrand headers as well.

It might make sense that this is not the case anymore, but I don't know.
