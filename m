From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Tue, 25 Jun 2024 11:55:50 +0000
Message-ID: <318552.rc1652666417@nixpkgs.nixlore.dev>
In-Reply-To: <318552.r2138445071@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.r2138445071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1652666417
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/3.x.nix b/pkgs/by-name/do/doomsday-engine/3.x.nix
> @@ -0,0 +1,66 @@
> [...]
> +              inherit (prev.src) owner repo;
> +              rev = "v4.1.0";
> +              hash = "sha256-mTCK3Rud8Fwl8wtWSqTakYr7Tkd1X2bl/9rVHscL5gE=";
> +            };
> +            outputs = [ "out" ]; # Assimp 4.x doesn't have the lib output
> +            cmakeFlags = [
> +              "-DASSIMP_BUILD_ASSIMP_TOOLS=OFF"
> +              "-DASSIMP_BUILD_TESTS=OFF"

```suggestion
              (lib.cmakeFeature "ASSIMP_BUILD_ASSIMP_TOOLS" "OFF")
              (lib.cmakeFeature "ASSIMP_BUILD_TESTS" "OFF")
```
