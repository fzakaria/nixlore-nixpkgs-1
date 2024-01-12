From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.backendStdenv.cc: gccForLibs
Date: Fri, 12 Jan 2024 08:53:38 +0000
Message-ID: <275947.rc1450076381@nixpkgs.nixlore.dev>
In-Reply-To: <275947.patch.8eda4c36a50d@nixpkgs.nixlore.dev>
References: <275947@nixpkgs.nixlore.dev> <275947.patch.8eda4c36a50d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275947#discussion_r1450076381
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -110,6 +110,9 @@ let
>    gccForLibs_solib = getLib gccForLibs
>      + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
>  
> +  # Analogously to cc_solib and gccForLibs_solib
> +  libcxx_solib = "${lib.getLib libcxx}/lib";

I would have expected to see this

```suggestion
  # Analogously to cc_solib and gccForLibs_solib
  libcxx_solib = getLib libcxx
    + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
```

Why do we (or do we not) nest when cross-compiling (beside the pain it causes our tooling, apparently https://github.com/NixOS/nixpkgs/pull/279952#discussion_r1449688281).
