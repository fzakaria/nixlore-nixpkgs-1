From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] video2x: init at 6.4.0
Date: Sun, 02 Mar 2025 21:28:04 +0000
Message-ID: <385636.rc1976722047@nixpkgs.nixlore.dev>
In-Reply-To: <385636.rc1976720259@nixpkgs.nixlore.dev>
References: <385636@nixpkgs.nixlore.dev> <385636.rc1976720259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385636#discussion_r1976722047
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/video2x/package.nix b/pkgs/by-name/vi/video2x/package.nix
> @@ -0,0 +1,97 @@
> [...]
> +      vulkan-tools
> +    ]
> +    ++ lib.optionals stdenv.cc.isClang [
> +      llvmPackages.openmp
> +    ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" false)

https://github.com/k4yt3x/video2x/blob/master/CMakeLists.txt#L19

Not sure we want to build library, so I thought to set that to `NO`
