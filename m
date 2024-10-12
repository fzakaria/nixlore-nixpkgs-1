From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-protocols: 1.37 -> 1.38
Date: Sat, 12 Oct 2024 20:09:09 +0000
Message-ID: <348117.rc1797770017@nixpkgs.nixlore.dev>
In-Reply-To: <348117.patch.05211ae9926e@nixpkgs.nixlore.dev>
References: <348117@nixpkgs.nixlore.dev> <348117.patch.05211ae9926e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348117#discussion_r1797770017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/wayland/protocols.nix b/pkgs/development/libraries/wayland/protocols.nix
> @@ -2,20 +2,20 @@
> [...]
> +  version = "1.38";
>  
>    doCheck = stdenv.hostPlatform == stdenv.buildPlatform &&
>    # https://gitlab.freedesktop.org/wayland/wayland-protocols/-/issues/48
>    stdenv.hostPlatform.linker == "bfd" && lib.meta.availableOn stdenv.hostPlatform wayland;
>  
>    src = fetchurl {
>      url = "https://gitlab.freedesktop.org/wayland/${finalAttrs.pname}/-/releases/${finalAttrs.version}/downloads/${finalAttrs.pname}-${finalAttrs.version}.tar.xz";

```suggestion
    url = "https://gitlab.freedesktop.org/wayland/wayland-protocols/-/releases/${finalAttrs.version}/downloads/wayland-protocols-${finalAttrs.version}.tar.xz";
```
