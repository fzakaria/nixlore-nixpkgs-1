From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mednafen refactors
Date: Thu, 18 Apr 2024 09:42:31 +0000
Message-ID: <304942.rc1570380899@nixpkgs.nixlore.dev>
In-Reply-To: <304942.rc1569919097@nixpkgs.nixlore.dev>
References: <304942@nixpkgs.nixlore.dev> <304942.rc1569919097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/304942#discussion_r1570380899
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mednafen/package.nix b/pkgs/by-name/me/mednafen/package.nix
> @@ -1,33 +1,39 @@
> [...]
>      hash = "sha256-2j+88Ch3+b4PAov6XRy1npU6QEm5D+fjk4ijOG2fNi4=";
>    };
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  outputs = [ "out" "doc" ];
> +
> +  nativeBuildInputs = [
> +    SDL2

When using `strictDeps = true`, we need two SDLs: the one that runs `sdl-config` from building platform and the other that installs SDL libs to target platform.

https://discourse.nixos.org/t/always-be-cross-compiling-slides-by-matthew-bauer-pdf/30287
