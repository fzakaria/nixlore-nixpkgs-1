From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsupermesh: init at 2025.3.0
Date: Wed, 30 Apr 2025 19:03:56 +0000
Message-ID: <403098.rc2069288273@nixpkgs.nixlore.dev>
In-Reply-To: <403098.rc2069283060@nixpkgs.nixlore.dev>
References: <403098@nixpkgs.nixlore.dev> <403098.rc2069283060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403098#discussion_r2069288273
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libsupermesh/package.nix b/pkgs/by-name/li/libsupermesh/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    gfortran
> +    cmake
> +    ninja
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
> +  ];

line in adapters.nix ensure a static library is built on hostPlatform that support static lib only.
I am adding this line to ensure a shared library is built when possible.
