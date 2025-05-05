From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] luau-lsp: init at 1.45.0
Date: Mon, 05 May 2025 22:14:31 +0000
Message-ID: <395892.rc2074274090@nixpkgs.nixlore.dev>
In-Reply-To: <395892.patch.3ac12307ee22@nixpkgs.nixlore.dev>
References: <395892@nixpkgs.nixlore.dev> <395892.patch.3ac12307ee22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395892#discussion_r2074274090
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lu/luau-lsp/package.nix b/pkgs/by-name/lu/luau-lsp/package.nix
> @@ -0,0 +1,53 @@
> [...]
> +    tag = finalAttrs.version;
> +    hash = "sha256-xuFgt0Idl17knZ8fkFFILYq2EixAMP6nefuA0Jx7ISA=";
> +    fetchSubmodules = true;
> +  };
> +
> +  NIX_CFLAGS_COMPILE = "-Wno-error";
> +
> +  nativeBuildInputs = [ cmake ];

This fixes darwin build

```suggestion
  NIX_CFLAGS_COMPILE = "-Wno-error";
  
  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
  ];

  nativeBuildInputs = [ cmake ];
```
