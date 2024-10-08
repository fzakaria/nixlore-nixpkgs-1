From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvpl: 2.10.1 -> 2.13.0
Date: Tue, 08 Oct 2024 20:48:22 +0000
Message-ID: <347328.rc1792491057@nixpkgs.nixlore.dev>
In-Reply-To: <347328.patch.2e279ed7ee19@nixpkgs.nixlore.dev>
References: <347328@nixpkgs.nixlore.dev> <347328.patch.2e279ed7ee19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347328#discussion_r1792491057
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvpl/package.nix b/pkgs/by-name/li/libvpl/package.nix
> @@ -24,13 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -      "-DENABLE_DRI3=ON"
> -      "-DENABLE_DRM=ON"
> -      "-DENABLE_VA=ON"
> -      "-DENABLE_WAYLAND=ON"
> -      "-DENABLE_X11=ON"
> -      "-DINSTALL_EXAMPLE_CODE=OFF"
> -      "-DBUILD_TOOLS=OFF"
> +    (lib.cmakeBool "BUILD_TESTS" finalAttrs.doCheck)

```suggestion
    (lib.cmakeBool "BUILD_TESTS" finalAttrs.finalPackage.doCheck)
```
