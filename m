From: "mzabani" <mzabani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codd: init at 0.1.6
Date: Sun, 10 Nov 2024 12:12:40 +0000
Message-ID: <338660.rc1835677492@nixpkgs.nixlore.dev>
In-Reply-To: <338660.rc1827048422@nixpkgs.nixlore.dev>
References: <338660@nixpkgs.nixlore.dev> <338660.rc1827048422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338660#discussion_r1835677492
X-GitHub-Login: mzabani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/codd/default.nix b/pkgs/development/tools/database/codd/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  testFlags = [
> +    "--skip"
> +    "/DbDependentSpecs/"
> +    "--skip"
> +    "/SystemResourcesSpecs/"
> +  ];
> +
> +  description = "CLI tool that applies plain postgres SQL migrations atomically with strong and automatic cross-environment schema equality checks";

Thanks! I tried that but then building led to an error. Maybe Haskell's `mkDerivation` is different and requires these as top-level attributes? That's what it seems like from looking at other Haskell packages like Koka:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/koka/default.nix#L100-L107

I rebased to resolve the conflict and pushed again just in case.
