From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gz-utils: init at 3.1.1
Date: Thu, 24 Apr 2025 21:55:31 +0000
Message-ID: <401219.rc2059296870@nixpkgs.nixlore.dev>
In-Reply-To: <401219.patch.b9e4c667fd4f@nixpkgs.nixlore.dev>
References: <401219@nixpkgs.nixlore.dev> <401219.patch.b9e4c667fd4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401219#discussion_r2059296870
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gz/gz-utils/package.nix b/pkgs/by-name/gz/gz-utils/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    gz-cmake
> +    spdlog
> +  ];
> +

Additionally, I don't think we want to use the vendored `cli11`, so
```nix
buildInputs = [ cli11 spdlog ];

cmakeFlags = [
  (lib.cmakeBool "GZ_UTILS_VENDOR_CLI11" false)
];
```
