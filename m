From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyprlock: 0.2.0 -> 0.3.0
Date: Wed, 24 Apr 2024 14:02:31 +0000
Message-ID: <303119.rc1577950974@nixpkgs.nixlore.dev>
In-Reply-To: <303119.rc1577821982@nixpkgs.nixlore.dev>
References: <303119@nixpkgs.nixlore.dev> <303119.rc1577821982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303119#discussion_r1577950974
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlock/package.nix b/pkgs/by-name/hy/hyprlock/package.nix
> @@ -18,15 +18,20 @@
> [...]
>      rev = "v${finalAttrs.version}";
> -    hash = "sha256-1p6Y/8+ETaz7GQ8wsXLUTrk2dD0YN9ySOfwjRp2TSG4=";
> +    hash = "sha256-rbzVe2WNdHynJrnyJsKOOrV8yuuJ7QIuah3ZHWERSnA=";
>    };
>  
> +  patches = [
> +    # remove PAM file install check
> +    ./cmake.patch

Seems to fail with the below without the patch.

```
Install the project...
-- Install configuration: "Release"
-- Installing: /nix/store/zn5sphvzjmdp36cs19k2bfya1wl8s7l1-hyprlock-0.3.0/bin/hyprlock
CMake Error at cmake_install.cmake:72 (install):
  install command is not scriptable
```
