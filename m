From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] makePythonWriter: allow providing function for libraries
Date: Tue, 15 Apr 2025 19:26:03 +0000
Message-ID: <305163.rc2045310975@nixpkgs.nixlore.dev>
In-Reply-To: <305163.patch.03959029e6b4@nixpkgs.nixlore.dev>
References: <305163@nixpkgs.nixlore.dev> <305163.patch.03959029e6b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305163#discussion_r2045310975
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
> @@ -927,7 +927,12 @@ rec {
>        // {
>          interpreter =
>            if pythonPackages != pkgs.pypy2Packages || pythonPackages != pkgs.pypy3Packages then
> -            if libraries == [ ] then python.interpreter else (python.withPackages (ps: libraries)).interpreter
> +            if libraries == [ ] then
> +              python.interpreter
> +            else if (lib.isFunction libraries) then
> +              (python.withPackages (ps: libraries ps)).interpreter

```suggestion
              (python.withPackages libraries).interpreter
```
