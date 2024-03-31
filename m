From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kmax: init at 4.5.2
Date: Sun, 31 Mar 2024 18:51:58 +0000
Message-ID: <285338.rc1545780886@nixpkgs.nixlore.dev>
In-Reply-To: <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
References: <285338@nixpkgs.nixlore.dev> <285338.patch.69f2debc286f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285338#discussion_r1545780886
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/km/kmax/package.nix b/pkgs/by-name/km/kmax/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +    meta = {
> +      homepage = "https://github.com/paulgazz/kmax";
> +      description = "Linux Kconfig constraint SAT/SMT solver";
> +      changelog = "https://github.com/paulgazz/kmax/releases/tag/${finalAttrs.src.rev}";
> +      license = with lib.licenses; [ gpl2Plus ];
> +      mainProgram = "kmax";
> +      maintainers = with lib.maintainers; [ AndersonTorres ];

```suggestion
      maintainers = with lib.maintainers; [ AndersonTorres ];
      # fatal error: 'malloc.h' file not found
      broken = stdenv.isDarwin;
```
see ofborg attempting to build this on darwin
