From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tahoe-lafs: unstable-2021-07-09 -> 1.19.0
Date: Wed, 05 Mar 2025 10:10:40 +0000
Message-ID: <387244.rc1981092283@nixpkgs.nixlore.dev>
In-Reply-To: <387244.rc1981088159@nixpkgs.nixlore.dev>
References: <387244@nixpkgs.nixlore.dev> <387244.rc1981088159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387244#discussion_r1981092283
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tahoe-lafs/package.nix b/pkgs/by-name/ta/tahoe-lafs/package.nix
> @@ -150,11 +105,34 @@ python3Packages.buildPythonApplication rec {
> [...]
> +    ];
> +  versionCheckProgram = "${placeholder "out"}/bin/tahoe";
> +  versionCheckProgramArg = "--version";
> +
>    checkPhase = ''
> +    runHook preCheck
> +
> +    runHook versionCheckHook

I thought so, but here it doesn't work.
Completely commenting the `checkPhase` works (i.e. `versionCheckHook` runs), but when writing it explicitly, it doesn't run.

Maybe it's caused by the fact that `buildPython{Application,Package}` map `checkPhase` to `installCheckPhase`...
