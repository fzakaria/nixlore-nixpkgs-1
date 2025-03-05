From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tahoe-lafs: unstable-2021-07-09 -> 1.19.0
Date: Wed, 05 Mar 2025 10:08:02 +0000
Message-ID: <387244.rc1981088159@nixpkgs.nixlore.dev>
In-Reply-To: <387244.patch.d35993a5ff6c@nixpkgs.nixlore.dev>
References: <387244@nixpkgs.nixlore.dev> <387244.patch.d35993a5ff6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387244#discussion_r1981088159
X-GitHub-Login: SuperSandro2000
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

Isn't that running in preCheck? That sounds like a bug to me.
