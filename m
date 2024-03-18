From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Package] Added DITA-OT Package
Date: Mon, 18 Mar 2024 21:14:28 +0000
Message-ID: <295432.rc1529287870@nixpkgs.nixlore.dev>
In-Reply-To: <295432.r1944153811@nixpkgs.nixlore.dev>
References: <295432@nixpkgs.nixlore.dev> <295432.r1944153811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295432#discussion_r1529287870
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/di/dita-ot/package.nix b/pkgs/by-name/di/dita-ot/package.nix
> @@ -0,0 +1,47 @@
> [...]
> +    hash = "sha256-PtscKsQwW1uBu0OfVHi7/d9JujGx12nZT+W3uMPQQWc=";
> +  };
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/
> +    cp -r $src/* $out/

The result from this is:

```
bin/
build.xml
catalog-dita.xml
config/
docsrc/
integrator.xml
lib/
LICENSE
NOTICES.txt
plugins/
resources/
share/
startcmd.bat
startcmd.sh
```

This causes some (potential) problems: if one adds `dita-ot` to `environment.systemPackages`, the contents of `bin`, `lib` and `share` get symlinked to `/run/current-system/sw`. In the case of this package it means that all of the JARs in `lib/` get symlinked directly to `/run/current-system/sw/lib` and all of the directories (like `topics`, `css`, etc.) in `share/doc` get symlinked to the top level of `/run/current-system/sw/share/doc`.

I suggest you create a directory like `$out/dita-ot` or `$out/share/dita-ot`, copy the contents of the package there and then create wrappers in `$out/bin`. A (somewhat complicated) example of this is [JetBrains IDEs](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/editors/jetbrains/bin/linux.nix#L94-L95).

Another issue is that the application won’t run if you don’t have `java` in the `PATH` or `JAVA_HOME` set otherwise. You should use [`wrapProgram`](https://nixos.org/manual/nixpkgs/stable/#fun-wrapProgram) to create a wrapper that sets `JAVA_HOME` to `jdk17.home` (again, check the JetBrains example). If there are any other run-time dependencies, they should also be added to `PATH` using the wrapper.
