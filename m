From: "marzipankaiser" <marzipankaiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python311Packages.spsdk: 2.0.1 -> 2.1.0
Date: Tue, 20 Feb 2024 18:48:45 +0000
Message-ID: <289865.rc1496335353@nixpkgs.nixlore.dev>
In-Reply-To: <289865.patch.607a7c79aa9a@nixpkgs.nixlore.dev>
References: <289865@nixpkgs.nixlore.dev> <289865.patch.607a7c79aa9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289865#discussion_r1496335353
X-GitHub-Login: marzipankaiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pynitrokey/package.nix b/pkgs/by-name/py/pynitrokey/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +        cargoDeps = rustPlatform.fetchCargoTarball {
> +          inherit src;
> +          sourceRoot = "${old.pname}-${version}/${old.cargoRoot}";
> +          name = "${old.pname}-${version}";
> +          hash = "sha256-VeZhKisCPDRvmSjGNwCgJJeVj65BZ0Ge+yvXbZw86Rw=";
> +        };
> +        patches = [ ];
> +        doCheck = false; # would require overriding cryptography-vectors

If the tests fail without overriding `cryptogtaphy-vectors`, then not doing this might also break functionality, no?
