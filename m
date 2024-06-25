From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Tue, 25 Jun 2024 11:54:46 +0000
Message-ID: <318552.rc1652664736@nixpkgs.nixlore.dev>
In-Reply-To: <318552.patch.0e13698eed48@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.patch.0e13698eed48@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1652664736
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/package.nix b/pkgs/by-name/do/doomsday-engine/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +    xorg.libXrandr
> +    xorg.libXxf86vm
> +  ];
> +
> +  # TODO: enable FMOD support by setting FMOD_DIR
> +  cmakeFlags = [
> +    "-DDENG_ASSIMP_EMBEDDED=NO" # Use system assimp
> +    "-DDE_PREFIX=${placeholder "out"}" # Legacy output prefix

```suggestion
    (lib.cmakeFeature "DENG_ASSIMP_EMBEDDED" "NO") # Use system assimp
    (lib.cmakeFeature "DE_PREFIX" (placeholder "out")) # Legacy output prefix
```
