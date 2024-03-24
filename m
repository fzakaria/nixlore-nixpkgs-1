From: "dwf" <dwf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages_6.hiprand: init at 6.0.2
Date: Sun, 24 Mar 2024 20:03:00 +0000
Message-ID: <298451.rc1536901638@nixpkgs.nixlore.dev>
In-Reply-To: <298451.rc1536713959@nixpkgs.nixlore.dev>
References: <298451@nixpkgs.nixlore.dev> <298451.rc1536713959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298451#discussion_r1536901638
X-GitHub-Login: dwf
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

I think that was just an unintended consequence of assigning `hiprand = rocrand;` on L153 of the root `default.nix` rather than a design feature.
