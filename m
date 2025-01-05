From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sea-orm-cli: 1.1.1 -> 1.1.3
Date: Sun, 05 Jan 2025 20:41:47 +0000
Message-ID: <369355.rc1903336655@nixpkgs.nixlore.dev>
In-Reply-To: <369355.patch.d6ad42c30859@nixpkgs.nixlore.dev>
References: <369355@nixpkgs.nixlore.dev> <369355.patch.d6ad42c30859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369355#discussion_r1903336655
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/sea-orm-cli/package.nix b/pkgs/by-name/se/sea-orm-cli/package.nix
> @@ -1,36 +1,41 @@
> [...]
> -  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ darwin.apple_sdk.frameworks.SystemConfiguration ];
> +  buildInputs = [ openssl ];
>  
> -  cargoHash = "sha256-r5nqzu79z/XdrqvaJ+5ylZI6tC/SKTzmoOSgkbAaPn4=";
> +  cargoHash = "sha256-ZdKDQUBpFEVBvvGCulRH+riTeLoXGMMBn2RGSL1uUy4=";
>  
> -  meta = with lib; {
> +  updateScript = nix-update-script { };

This should be in `passthru = { }` and go right before `meta`.
