From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mim-solvers: init at 0.0.5
Date: Sat, 02 Nov 2024 17:53:52 +0000
Message-ID: <345494.rc1826609609@nixpkgs.nixlore.dev>
In-Reply-To: <345494.patch.f2800a6eb3b8@nixpkgs.nixlore.dev>
References: <345494@nixpkgs.nixlore.dev> <345494.patch.f2800a6eb3b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345494#discussion_r1826609609
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/mim-solvers/package.nix b/pkgs/by-name/mi/mim-solvers/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      ""
> +  '';
> +
> +  nativeBuildInputs = [
> +    cmake
> +    pkg-config
> +  ];
> +  buildInputs = lib.optional stdenv.isDarwin llvmPackages.openmp;

```suggestion
  buildInputs = lib.optional stdenv.hostPlatform.isDarwin llvmPackages.openmp;
```
