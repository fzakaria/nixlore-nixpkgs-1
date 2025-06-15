From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel: fix update script
Date: Sun, 15 Jun 2025 15:06:39 +0000
Message-ID: <416942.rc2148235483@nixpkgs.nixlore.dev>
In-Reply-To: <416942.patch.4d81e28f3ac5@nixpkgs.nixlore.dev>
References: <416942@nixpkgs.nixlore.dev> <416942.patch.4d81e28f3ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416942#discussion_r2148235483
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

Wouldn't the following work just as well?

```suggestion
  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };
```
