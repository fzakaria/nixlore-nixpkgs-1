From: "starzation" <starzation@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vinegar: 1.5.9 -> 1.6.0
Date: Sat, 30 Dec 2023 07:55:04 +0000
Message-ID: <276396.rc1438499807@nixpkgs.nixlore.dev>
In-Reply-To: <276396.patch.e5ab70f4eea4@nixpkgs.nixlore.dev>
References: <276396@nixpkgs.nixlore.dev> <276396.patch.e5ab70f4eea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276396#discussion_r1438499807
X-GitHub-Login: starzation
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
> @@ -25,46 +27,46 @@
> [...]
> +  buildInputs = [ libGL libxkbcommon xorg.libX11 xorg.libXcursor xorg.libXfixes wayland vulkan-headers wine ];
>  
> -    buildPhase = ''
> -      runHook preBuild
> -      make PREFIX=$out
> -      runHook postBuild
> -    '';
> +  buildPhase = ''

Can't we just replace build, install hook with makeFlags?

```suggestion
  makeFlags = [
    "PREFIX=${builtins.placeholder "out"}"
  ];
```
