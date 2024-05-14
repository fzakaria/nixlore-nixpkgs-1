From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pcsx2: 1.7.5587 -> 1.7.5779
Date: Tue, 14 May 2024 09:52:51 +0000
Message-ID: <305509.rc1599734863@nixpkgs.nixlore.dev>
In-Reply-To: <305509.patch.f66076f374bf@nixpkgs.nixlore.dev>
References: <305509@nixpkgs.nixlore.dev> <305509.patch.f66076f374bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305509#discussion_r1599734863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pc/pcsx2/package.nix b/pkgs/by-name/pc/pcsx2/package.nix
> @@ -107,12 +108,9 @@ llvmPackages_17.stdenv.mkDerivation rec {
> [...]
> -        vulkan-loader
> -      ] ++ cubeb.passthru.backendLibs);
> -    in [
> -      "--prefix LD_LIBRARY_PATH : ${libs}"
> -    ];
> +      libs = lib.makeLibraryPath ([ vulkan-loader ] ++ cubeb.passthru.backendLibs);
> +    in
> +    [ "--prefix LD_LIBRARY_PATH : ${libs}" ];

```suggestion
  qtWrapperArgs = [
    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath ([ vulkan-loader ] ++ cubeb.passthru.backendLibs)}"
  ];
```
