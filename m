From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages_{10*,11*}: warn about upcoming removal
Date: Sun, 15 Sep 2024 22:42:12 +0000
Message-ID: <342112.rc1760371332@nixpkgs.nixlore.dev>
In-Reply-To: <342112.rc1760263389@nixpkgs.nixlore.dev>
References: <342112@nixpkgs.nixlore.dev> <342112.rc1760263389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342112#discussion_r1760371332
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -123,4 +123,6 @@ let
>      fixedPoints.extends composedExtension passthruFunction
>    );
>  in
> -cudaPackages
> +lib.warnIf (lib.versionOlder cudaVersion "12.0" && config.allowAliases)

> would these users be decently served by simply continuing to use old Nixpkgs versions

That's the baseline and the answer mostly is yes. "Mostly" because what, in fact, hasn't been "slow and stable" is nixpkgs' `cudaPackages` which has gone through several refactorings and still occasionally suffers from e.g. various dynamic loading issues

> Sounds like a challenge :) I’d hope that it’s as simple as just giving it a higher version,

It's slightly more complicated than that and my impression is that several people have already burned out on this one (e.g. I don't suppose @zeuner feels particularly enthusiastic about this exercise)
