From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doomsday-engine: init at 2.3.1, doomsday-engine_3: init at 3.0-unstable-2024-01-23
Date: Wed, 12 Jun 2024 01:10:18 +0000
Message-ID: <318552.rc1635652940@nixpkgs.nixlore.dev>
In-Reply-To: <318552.r2111705349@nixpkgs.nixlore.dev>
References: <318552@nixpkgs.nixlore.dev> <318552.r2111705349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318552#discussion_r1635652940
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doomsday-engine/generic.nix b/pkgs/by-name/do/doomsday-engine/generic.nix
> @@ -0,0 +1,71 @@
> [...]
> +  ] ++ nativeBuildInputs;
> +
> +  buildInputs = [
> +    SDL2
> +    SDL2_mixer
> +    the-foundation
> +    ncurses
> +  ] ++ buildInputs;

```suggestion
  buildInputs = [
    SDL2
    SDL2_mixer
    the-foundation
    ncurses
  ] ++ (drvArgs.buildInputs or [ ]);
```
