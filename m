From: "the-furry-hubofeverything" <the-furry-hubofeverything@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: Switch to fetching source git instead of source tarball
Date: Thu, 18 Apr 2024 01:17:13 +0000
Message-ID: <304116.rc1569760732@nixpkgs.nixlore.dev>
In-Reply-To: <304116.patch.162275504b96@nixpkgs.nixlore.dev>
References: <304116@nixpkgs.nixlore.dev> <304116.patch.162275504b96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304116#discussion_r1569760732
X-GitHub-Login: the-furry-hubofeverything
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -101,10 +102,30 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  ];
> +
> +  sourceRoot = "source";
> +
> +  prePatch = ''
> +    mkdir scripts/addons
> +    cp -Rv --no-preserve=all ../addons/* scripts/addons
> +  '';

```suggestion
  srcs = [
    (fetchFromGitea {
      inherit domain owner;

      repo = "blender";
      rev = "v${finalAttrs.version}";
      hash = "sha256-Adpn9ueRWHoH+PZLtH2m/HwulyGTkxVXF6jnEncO+Bk=";
    })
    (fetchFromGitea {
      name = "addons";
      inherit domain owner;

      repo = "blender-addons";
      rev = "v${finalAttrs.version}";
      hash = "sha256-OHEUtGiubZNf3nsT4LfHuGyOhfVPk2H3osZ1lWJL4jI=";
    })
    (fetchFromGitea {
      name = "addons-contrib";
      inherit domain owner;

      repo = "blender-addons-contrib";
      rev = "v${finalAttrs.version}";
      hash = "sha256-XbwtpMoD1GSbogQ7uIxtnoi1vRjOi6DvTTI7GqhlkSw=";
    })
    (fetchFromGitea {
      name = "assets";
      inherit domain owner;

      repo = "blender-assets";
      rev = "v${finalAttrs.version}";
      hash = "sha256-AkN+VpwPlWCXYtsfjzC99gqupzh96tT7VuTRQjkPBDg=";
    })
  ];

  sourceRoot = "source";

  prePatch = ''
    mkdir scripts/addons scripts/addons_contrib
    cp -rv --no-preserve=all ../addons/* scripts/addons
    cp -rv --no-preserve=all ../addons-contrib/* scripts/addons_contrib
    cp -rv --no-preserve=all ../assets/working/* release/datafiles/assets
  '';
```

This is to grab all sources without the use of LFS (domain and owner is added in let block)
