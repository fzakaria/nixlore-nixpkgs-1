From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Sat, 30 Aug 2025 06:10:43 +0000
Message-ID: <401257.rc2311807373@nixpkgs.nixlore.dev>
In-Reply-To: <401257.patch.a865b22a6e3c@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev> <401257.patch.a865b22a6e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#discussion_r2311807373
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
> @@ -1,5 +1,185 @@
> [...]
> +  meta = with lib; {
> +    description = "C++ cross-platform lightweight GUI library";
> +    homepage = "https://www.fltk.org";
> +    platforms = platforms.unix;
> +    # LGPL2 with static linking exception
> +    # https://www.fltk.org/COPYING.php
> +    license = licenses.lgpl2Only;
> +  };

Since we're refactoring this

```suggestion
  meta = {
    description = "C++ cross-platform lightweight GUI library";
    homepage = "https://www.fltk.org";
    platforms = lib.platforms.unix;
    # LGPL2 with static linking exception
    # https://www.fltk.org/COPYING.php
    license = lib.licenses.lgpl2Only;
  };
```
