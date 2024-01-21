From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ricochet-refresh: init at 3.0.18
Date: Sun, 21 Jan 2024 17:02:17 +0000
Message-ID: <281283.rc1460994835@nixpkgs.nixlore.dev>
In-Reply-To: <281283.patch.203e617d657a@nixpkgs.nixlore.dev>
References: <281283@nixpkgs.nixlore.dev> <281283.patch.203e617d657a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281283#discussion_r1460994835
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ri/ricochet-refresh/package.nix b/pkgs/by-name/ri/ricochet-refresh/package.nix
> @@ -0,0 +1,81 @@
> [...]
> +
> +  enableParallelBuilding = true;
> +
> +  # https://github.com/blueprint-freespeech/ricochet-refresh/blob/main/BUILDING.md
> +  cmakeFlags = [
> +    "-DCMAKE_BUILD_TYPE=MinSizeRel"
> +    "-DRICOCHET_REFRESH_INSTALL_DESKTOP=ON"
> +    "-DUSE_SUBMODULE_FMT=ON"

```suggestion
    (lib.cmakeFeature "CMAKE_BUILD_TYPE" "MinSizeRel")
    (lib.cmakeBool "RICOCHET_REFRESH_INSTALL_DESKTOP" true)
    (lib.cmakeBool "USE_SUBMODULE_FMT" true)
```
