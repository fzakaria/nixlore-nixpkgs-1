From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel: fix update script
Date: Sun, 15 Jun 2025 15:17:53 +0000
Message-ID: <416942.rc2148262565@nixpkgs.nixlore.dev>
In-Reply-To: <416942.rc2148235483@nixpkgs.nixlore.dev>
References: <416942@nixpkgs.nixlore.dev> <416942.rc2148235483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416942#discussion_r2148262565
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel/package.nix b/pkgs/by-name/st/steel/package.nix
> @@ -95,21 +95,27 @@ rustPlatform.buildRustPackage {
> [...]
> +        test "$tag" = "0" && tag="$version"; echo "$tag"
> +      '';
> +    })
> +    (nix-update-script {
> +      # Updating `cargoHash`
> +      extraArgs = [ "--version=skip" ];
> +    })
> +  ];

Which is fine, as `steel` has no git tags. See https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#versioning . There are tagged releases at [crates.io](https://crates.io/crates/steel-interpreter) but this only has `0.5.0`. I don't really understand why parsing `Cargo.toml` is needed in order to set _some_ version, which isn't really helpful anyways.
