From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sobjectizer: init at 5.8.4
Date: Sat, 03 May 2025 11:06:09 +0000
Message-ID: <403862.rc2072373630@nixpkgs.nixlore.dev>
In-Reply-To: <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
References: <403862@nixpkgs.nixlore.dev> <403862.patch.2c503c36992b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403862#discussion_r2072373630
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sobjectizer/package.nix b/pkgs/by-name/so/sobjectizer/package.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  nativeBuildInputs = [ cmake ];
> +
> +  cmakeDir = "../dev";
> +
> +  cmakeFlags = lib.optionals (buildExamples) [ "-DBUILD_EXAMPLES=ON" ] ++
> +               lib.optionals (buildTests)    [ "-DBUILD_TESTS=ON" ] ++
> +               lib.optionals (buildAll)      [ "-DBUILD_ALL=ON" ];

Prefer `(lib.cmakeBool "BUILD_EXAMPLES" buildExamples)` to `lib.optionals`
