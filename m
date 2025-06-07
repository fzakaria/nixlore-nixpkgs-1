From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tic-80: update to git HEAD and fix build
Date: Sat, 07 Jun 2025 05:59:35 +0000
Message-ID: <414270.rc2133434584@nixpkgs.nixlore.dev>
In-Reply-To: <414270.patch.b119dcca69b0@nixpkgs.nixlore.dev>
References: <414270@nixpkgs.nixlore.dev> <414270.patch.b119dcca69b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414270#discussion_r2133434584
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tic-80/package.nix b/pkgs/by-name/ti/tic-80/package.nix
> @@ -72,7 +79,18 @@ stdenv.mkDerivation rec {
> [...]
> +    "-DBUILD_WITH_FENNEL=On"
> +    "-DBUILD_WITH_JANET=On"
> +    "-DBUILD_WITH_JS=On"
> +    "-DBUILD_WITH_LUA=On"
> +    "-DBUILD_WITH_RUBY=On"
> +    "-DBUILD_WITH_SCHEME=On"
> +    "-DBUILD_WITH_SQUIRREL=On"
> +  ];

```suggestion
  cmakeFlags = [
    (lib.cmakeBool "BUILD_PRO" withPro)
    "-DBUILD_STATIC=On"
    "-DPREFER_SYSTEM_LIBRARIES=On"
    "-DBUILD_SDLGPU=On"
    "-DBUILD_WITH_FENNEL=On"
    "-DBUILD_WITH_JANET=On"
    "-DBUILD_WITH_JS=On"
    "-DBUILD_WITH_LUA=On"
    "-DBUILD_WITH_RUBY=On"
    "-DBUILD_WITH_SCHEME=On"
    "-DBUILD_WITH_SQUIRREL=On"
  ];
```

You can also change the others, or leave them there
