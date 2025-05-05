From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] beamPackages.mixRelease: support escript properly
Date: Mon, 05 May 2025 17:08:04 +0000
Message-ID: <404412.rc2073831495@nixpkgs.nixlore.dev>
In-Reply-To: <404412.patch.17ebe93f77d1@nixpkgs.nixlore.dev>
References: <404412@nixpkgs.nixlore.dev> <404412.patch.17ebe93f77d1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404412#discussion_r2073831495
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/beam-modules/mix-release.nix b/pkgs/development/beam-modules/mix-release.nix
> @@ -199,14 +203,28 @@ stdenv.mkDerivation (
>  
>          mix compile --no-deps-check ${lib.concatStringsSep " " compileFlags}
>  
> +        ${lib.optionalString (escriptBinName != null) ''
> +          mix do escript.build

```suggestion
          mix escript.build --no-deps-check
```

do is unnecessary for a single task, but more importantly mix may try and check deps while building.
