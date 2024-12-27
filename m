From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fvm: init at 3.2.1
Date: Fri, 27 Dec 2024 13:39:12 +0000
Message-ID: <368392.rc1898517518@nixpkgs.nixlore.dev>
In-Reply-To: <368392.patch.8427da32b1fe@nixpkgs.nixlore.dev>
References: <368392@nixpkgs.nixlore.dev> <368392.patch.8427da32b1fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368392#discussion_r1898517518
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fv/fvm/package.nix b/pkgs/by-name/fv/fvm/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pubspecLock = lib.importJSON ./pubspec.lock.json;
> +
> +  nativeBuildInputs = [
> +    clang
> +    pkg-config
> +    gtk3
> +    cmake
> +  ];

```suggestion
  nativeBuildInputs = [
    cmake
    pkg-config
  ];
  
  buildInputs = [ gtk3 ];
```

If you really need `clang` instead of `gcc`, please override stdenv for `buildDartApplication`:

```nix
buildDartApplication.override { stdenv = clangStdenv; } { ... }
```
