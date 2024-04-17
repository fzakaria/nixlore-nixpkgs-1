From: "sysedwinistrator" <sysedwinistrator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swww: 0.9.1 -> 0.9.4
Date: Wed, 17 Apr 2024 22:26:02 +0000
Message-ID: <304842.rc1569615980@nixpkgs.nixlore.dev>
In-Reply-To: <304842.patch.f5fa30df6564@nixpkgs.nixlore.dev>
References: <304842@nixpkgs.nixlore.dev> <304842.patch.f5fa30df6564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304842#discussion_r1569615980
X-GitHub-Login: sysedwinistrator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/swww/package.nix b/pkgs/by-name/sw/swww/package.nix
> @@ -1,25 +1,29 @@
> [...]
>      repo = "swww";
>      rev = "refs/tags/v${version}";
> -    hash = "sha256-JtwNrdXZbmR7VZeRiXcLEEOq1z7bF8idjp2D1Zpf3Z4=";
> +    hash = "sha256-LvSPKg8cWlwKu4a+P/G0dOqV+aPsUq3axI1QqnLj4U8=";
>    };
>  
> -  cargoHash = "sha256-FC3HeqWAMOTm2Tmzg+Sn/j0ZXyd8nsYH64MlwQwr8W0=";
> +  cargoLock.lockFile = "${src}/Cargo.lock";

This is import-from-derivation (`src` is a derivation), which is not allowed in nixpkgs for performance reasons. But you could copy the Cargo.lock here and reference it directly as `./Cargo.lock`. It's not pretty, but AFAIK it's the only way to get the latest bugfix merged right now.
