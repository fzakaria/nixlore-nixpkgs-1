From: "jackyliu16" <jackyliu16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eudic: init at 13.5.2
Date: Fri, 28 Jun 2024 12:27:44 +0000
Message-ID: <322461.rc1658668629@nixpkgs.nixlore.dev>
In-Reply-To: <322461.rc1656965957@nixpkgs.nixlore.dev>
References: <322461@nixpkgs.nixlore.dev> <322461.rc1656965957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322461#discussion_r1658668629
X-GitHub-Login: jackyliu16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/eu/eudic/package.nix b/pkgs/by-name/eu/eudic/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +    # Copy & Paste Original File
> +    echo $out
> +    mkdir -p $out
> +    cp -r usr/* $out/
> +
> +    # Build Wrapper
> +    makeWrapper $out/share/eusoft-eudic/eudic $out/bin/eudic \
> +      --argv0 "eudic" \

seems it wasn't capable in this version

```
➜  nixpkgs git:(new-eudic) ✗ nix-build . -A eudic 
this derivation will be built:
  /nix/store/swl03lq4jhdg32p9z5vpdf7bvppp253h-eudic-13.5.2.drv
building '/nix/store/swl03lq4jhdg32p9z5vpdf7bvppp253h-eudic-13.5.2.drv'...
Running phase: unpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: glibPreInstallPhase
Running phase: installPhase
/nix/store/k34h1c9qxrp9x006kdbimdp1fvww4cjy-eudic-13.5.2
/nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux/setup: line 1590: --inherit-argv0: command not found
error: builder for '/nix/store/swl03lq4jhdg32p9z5vpdf7bvppp253h-eudic-13.5.2.drv' failed with exit code 127;
       last 10 log lines:
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > no configure script, doing nothing
       > Running phase: buildPhase
       > no Makefile or custom buildPhase, doing nothing
       > Running phase: glibPreInstallPhase
       > Running phase: installPhase
       > /nix/store/k34h1c9qxrp9x006kdbimdp1fvww4cjy-eudic-13.5.2
       > /nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux/setup: line 1590: --inherit-argv0: command not found
       For full logs, run 'nix log /nix/store/swl03lq4jhdg32p9z5vpdf7bvppp253h-eudic-13.5.2.drv'.   
```
