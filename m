From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: run tests in a passthru
Date: Tue, 01 Jul 2025 11:06:35 +0000
Message-ID: <421459.rc2177279030@nixpkgs.nixlore.dev>
In-Reply-To: <421459.rc2177210967@nixpkgs.nixlore.dev>
References: <421459@nixpkgs.nixlore.dev> <421459.rc2177210967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421459#discussion_r2177279030
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -118,7 +118,12 @@ buildDotnetModule (finalAttrs: {
> [...]
>  
> -  doCheck = true;
> +  # Avoid running `dotnet test` in the main package:
> +  # - The test-suite is slow
> +  # - Some tests fail intermittently
> +  # - The package is often uncached; especially the unfree variant
> +  # - We can enable tests in a `passthru.tests` override
> +  doCheck = false;

I'm not convinced. Presumably you could make the same argument for nearly any attribute, which is why `.overrideAttrs` exists separately from `.override`.

You may be referencing a workflow I'm unaware off, but if you were evaluating the file directly wouldn't you have to manually provide all its args anyway?

I would imagine someone who wants to override stuff at the CLI would do:
```sh
nix build '.#nexusmods-app' --apply 'pkg: pkg.overrideAttrs { doCheck = true; }'
# or
nix-build --expr '(import ./. { }).nexusmods-app.overrideAttrs { doCheck = true; }'
# or
nix-build --expr 'with import ./. { }; nexusmods-app.overrideAttrs { doCheck = true; }'
```

In this case, we already have `.tests.app` which overrides it for us, so at the command line you can build `nexusmods-app.tests` or `nexusmods-app.tests.app`.
