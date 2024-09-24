From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] esp-idf: init at v5.3
Date: Tue, 24 Sep 2024 20:26:13 +0000
Message-ID: <336992.rc1774034085@nixpkgs.nixlore.dev>
In-Reply-To: <336992.patch.5bd48756162f@nixpkgs.nixlore.dev>
References: <336992@nixpkgs.nixlore.dev> <336992.patch.5bd48756162f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336992#discussion_r1774034085
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/es/esp-idf/riscv32-esp-elf.nix b/pkgs/by-name/es/esp-idf/riscv32-esp-elf.nix
> @@ -0,0 +1,27 @@
> [...]
> +  inherit (sourceInfo) pname version;
> +  src = fetchurl { inherit (sourceInfo) name url sha256; };
> +
> +  dontBuild = true;
> +  installPhase = "cp -R . $out";
> +
> +  preFixup = lib.optionalString stdenv.isDarwin ''
> +    for lib in $out/libexec/gcc/riscv32-esp-elf/${builtins.head (lib.splitString "_" sourceInfo.version)}/*.so

Since you are dealing with pre built files here a lot, we need to add something like `sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];` into the `meta` section. Also make sure, that the `platform` in `meta` is properly set.
