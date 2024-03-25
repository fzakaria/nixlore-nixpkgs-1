From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] looking-glass-client: B6 -> B7-rc1
Date: Mon, 25 Mar 2024 19:12:10 +0000
Message-ID: <295287.rc1538110366@nixpkgs.nixlore.dev>
In-Reply-To: <295287.rc1538071121@nixpkgs.nixlore.dev>
References: <295287@nixpkgs.nixlore.dev> <295287.rc1538071121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295287#discussion_r1538110366
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/looking-glass-client/default.nix b/pkgs/applications/virtualization/looking-glass-client/default.nix
> @@ -43,35 +45,39 @@ let
> [...]
> +    sha256 = "sha256-ne1Q+67+P8RHcTsqdiSSwkFf0g3pSNT91WN/lsSzssU=";
>      fetchSubmodules = true;
>    };
>  
> +  patches = [
> +    # Fix failing cmake assertion when disabling X11 whithout explicitly enabling Wayland.
> +    ./0001-client-cmake-move-X11-config-directives-to-displayse.patch
> +  ];

thank you, may I suggest dropping the patch and changing to:
```suggestion
  patches = [
    # Fix failing cmake assertion when disabling X11 whithout explicitly enabling Wayland.
    # Can be removed after the next update.
    (fetchpatch {
      url = "https://github.com/gnif/LookingGlass/commit/20972cfd9b940fddf9e7f3d2887a271d16398979.patch";
      hash = "...";
    })
  ];
```
using fetchpatch is common practice in nixpkgs because it reduces our tarball and git history size while also making the origin of patches more transparent.
