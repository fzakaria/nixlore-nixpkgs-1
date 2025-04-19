From: "Yeshey" <Yeshey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: luanti: null context when constructing CivetServer
Date: Sat, 19 Apr 2025 15:24:34 +0000
Message-ID: <383670.c2816751795@nixpkgs.nixlore.dev>
In-Reply-To: <383670@nixpkgs.nixlore.dev>
References: <383670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383670#issuecomment-2816751795
X-GitHub-Login: Yeshey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

overriding the minetest package to always disable PROMETHEUS seems to have worked, i am now able to have more than one minetest instance running on different ports

```nix
    nixpkgs.overlays = 
    let
      disablePrometheus = final: prev: {
        minetest = prev.minetest.overrideAttrs (oldAttrs: {
          cmakeFlags = let
            # Filter out any existing flags containing "ENABLE_PROMETHEUS"
            filtered = prev.lib.filter (flag: !(prev.lib.strings.hasInfix "ENABLE_PROMETHEUS" flag)) oldAttrs.cmakeFlags;
          in
            filtered ++ [ "-DENABLE_PROMETHEUS=OFF" ];
        });
      };
    in [ disablePrometheus ];
```
