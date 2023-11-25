From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-unit: init at 2.18.0
Date: Sat, 25 Nov 2023 18:01:10 +0000
Message-ID: <269583.rc1405188859@nixpkgs.nixlore.dev>
In-Reply-To: <269583.patch.c953c85b9ebd@nixpkgs.nixlore.dev>
References: <269583@nixpkgs.nixlore.dev> <269583.patch.c953c85b9ebd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269583#discussion_r1405188859
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nix-unit/package.nix b/pkgs/by-name/ni/nix-unit/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +  nativeBuildInputs = [
> +    makeWrapper
> +    meson
> +    pkg-config
> +    ninja
> +    # nlohmann_json can be only discovered via cmake files
> +    cmake
> +  ] ++ (lib.optional stdenv.cc.isClang [ clang-tools ]);

```suggestion
  ] ++ lib.optional stdenv.cc.isClang clang-tools;
```
