From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kryptor: .NET 6 -> 8
Date: Tue, 10 Dec 2024 07:33:50 +0000
Message-ID: <363629.rc1877492290@nixpkgs.nixlore.dev>
In-Reply-To: <363629.rc1876970770@nixpkgs.nixlore.dev>
References: <363629@nixpkgs.nixlore.dev> <363629.rc1876970770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363629#discussion_r1877492290
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/update.sh b/pkgs/by-name/kr/kryptor/update.sh
> @@ -0,0 +1,6 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell --pure -i bash -p bash nix nix-update git cacert
> +set -euo pipefail
> +
> +nix-update kryptor

I think it's cleaner as it is now, even if it won't work for overridden packages, thanks for the suggestion though.


Bit off topic but are there any plans for `passthru.updateScript = nix-update-script { }` supporting dotnet and updating `deps.nix`?
It works with for example pnpm packages, where it updates the hash inside `pnpmDeps = pnpm.fetchDeps { hash = "..."; ... }`

Also currently it's nice that each nuget package from `deps.nix` (and soon `deps.json`) is a seperate derivation and can be built independently, but regarding to https://github.com/NixOS/nixpkgs/issues/327064, what do you think about something like `nugetDeps = dotnet_sdk.fetchNugetDeps { hash = "..."; ... };`? A similar movement is also happening for rust packages.
