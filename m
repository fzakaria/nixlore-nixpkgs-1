From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dkjson
Date: Sat, 02 Nov 2024 01:22:56 +0000
Message-ID: <345965.c2452783951@nixpkgs.nixlore.dev>
In-Reply-To: <345965@nixpkgs.nixlore.dev>
References: <345965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/345965#issuecomment-2452783951
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't test it, but it would be something like this to ensure it is pinned:

```nix
  luaPackages = prev.luaPackages // {
    dkjson = prev.luaPackages.dkjson.overrideAttrs {
      knownRockspec = (fetchurl {
        url    = "mirror://luarocks/dkjson-2.8-1.rockspec";
        hash = "sha256-arasJeX7yQ2Rg70RyepiGNvLdiyQz8Wn4HXrdTEIBBg=";
      }).outPath;
      src = fetchurl {
        url    = "http://dkolf.de/dkjson-lua/dkjson-2.8.tar.gz";
        hash = "sha256-JOjNO+uRwchh63uz+8m9QYu/+a1KpdBHGBYlgjajFTI=";
      };
    };
  };
