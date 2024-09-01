From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tomlplusplus: improve derivation
Date: Sun, 01 Sep 2024 20:40:43 +0000
Message-ID: <338825.rc1740190885@nixpkgs.nixlore.dev>
In-Reply-To: <338825.rc1740186420@nixpkgs.nixlore.dev>
References: <338825@nixpkgs.nixlore.dev> <338825.rc1740186420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338825#discussion_r1740190885
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  passthru = {
> +    updateScript = nix-update-script { };
> +    tests.pkg-config = testers.hasPkgConfigModules {
> +      package = finalAttrs.finalPackage;
> +    };
> +  };
> +
> +  meta = with lib; {

Not really. This is primarily a C++ library and the binaries that we package here are just examples from upstream. They aren't actually supported tools.

Once I fix upstream's cmake generation I can at least bring back split outputs for this package so users dont have to pull in these examples.
