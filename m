From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages_latest.broadcom_sta: add patch to compile on Kernel 6.12
Date: Wed, 27 Nov 2024 17:26:56 +0000
Message-ID: <359484.rc1861034017@nixpkgs.nixlore.dev>
In-Reply-To: <359484.patch.18a80ee43c6b@nixpkgs.nixlore.dev>
References: <359484@nixpkgs.nixlore.dev> <359484.patch.18a80ee43c6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359484#discussion_r1861034017
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/broadcom-sta/default.nix b/pkgs/os-specific/linux/broadcom-sta/default.nix
> @@ -66,7 +75,7 @@ stdenv.mkDerivation {
>  
>    nativeBuildInputs = kernel.moduleBuildDependencies;
>  
> -  patches = map (patch: "${rpmFusionPatches}/${patch}") patchset;
> +  patches = map (patch: "${rpmFusionPatches}/${patch}") patchset ++ [ unalignedInclude ];

```suggestion
  patches = map (patch: "${rpmFusionPatches}/${patch}") patchset ++ [
    (fetchpatch2 {
      url = "https://gist.githubusercontent.com/joanbm/20db669eed4d8367a457780747be8cb9/raw/5536ba1354b6b97013530e7345d3bf29e92225b1/broadcom-wl-fix-linux-6.12.patch";
      hash = "sha256-Y5VgWp0m5tNp8lxDhIg7IodbqyUsJVHHiVIFgP9ioHE=";
    })
  ];
```
and run nixfmt
