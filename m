From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bellepoule: init at 5.5
Date: Sat, 21 Feb 2026 15:32:13 +0000
Message-ID: <264799.rc2836283215@nixpkgs.nixlore.dev>
In-Reply-To: <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
References: <264799@nixpkgs.nixlore.dev> <264799.patch.0118153bb815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264799#discussion_r2836283215
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bellepoule/package.nix b/pkgs/by-name/be/bellepoule/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +  # Use system php
> +  # Disable git soft depend
> +  # Disable dch changelog generation
> +  patchPhase = ''
> +    runHook prePatch
> +    substituteInPlace ./sources/common/network/web_server.cpp --replace-fail "php7.4" "${php}/bin/php"
> +    substituteInPlace ./build/BellePoule/Makefile --replace-fail "git" "#git"
> +    substituteInPlace ./build/BellePoule/Makefile --replace-fail "dch" "echo Ignoring: dch"

non-blocking, but this can be combined into one call

```suggestion
    substituteInPlace ./build/BellePoule/Makefile \
      --replace-fail "git" "#git" \
      --replace-fail "dch" "echo Ignoring: dch"
```
