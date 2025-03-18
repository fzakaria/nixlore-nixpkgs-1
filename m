From: "RedEtherbloom" <RedEtherbloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALVR: Steam crash or pitch black view in headset (nixpkgs stable branch)
Date: Tue, 18 Mar 2025 16:40:15 +0000
Message-ID: <359680.c2733962670@nixpkgs.nixlore.dev>
In-Reply-To: <359680@nixpkgs.nixlore.dev>
References: <359680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359680#issuecomment-2733962670
X-GitHub-Login: RedEtherbloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Trying to get ALVR 20.12.0 on my current generation with an override, but I lack Nix + Rust experience. This doesn't work:
> 
>    pkgs.alvr.overrideAttrs (final: prev: rec {
>       pname = "alvr";
>       version = "20.12.0";
> 
>       src = pkgs.fetchFromGitHub {
>         owner = "alvr-org";
>         repo = "ALVR";
>         tag = "v${version}";
>         fetchSubmodules = true;
>         hash = "sha256-4tilgZCUY5PehR0SQDOBahLaPVH4n5cgE7Ghw+SCgQk=";
>       };
> 
>       cargoDeps = prev.cargoDeps.overrideAttrs (lib.const {
>         name = "${pname}-vendor.tar.gz";
>         inherit (final) src;
>         outputHash = "sha256-ocwNVdozZeF0hYDhYMshSbRHKfBFawIcO7UbTwk10xc=";
>       });
>     });
> 
> Got at least this far by following this advice: https://discourse.nixos.org/t/overriding-version-cant-find-new-cargohash/31502/6

Thanks for the hashes, it was a good starting point. We managed to make it build via this in our overlay:
```
alvr = prev.alvr.overrideAttrs (finalAttrs: prevAttrs: rec {
  pname = "alvr";
  version = "20.12.0";

  src = prev.fetchFromGitHub {
    owner = "alvr-org";
    repo = "ALVR";
    tag = "v${version}";
    fetchSubmodules = true;
    hash = "sha256-4tilgZCUY5PehR0SQDOBahLaPVH4n5cgE7Ghw+SCgQk=";
  };

  cargoDeps = prev.rustPlatform.fetchCargoVendor {
    name = "${pname}-vendor.tar.gz";
    inherit (finalAttrs) src;
    hash = "sha256-ocwNVdozZeF0hYDhYMshSbRHKfBFawIcO7UbTwk10xc=";
  };
});
```
