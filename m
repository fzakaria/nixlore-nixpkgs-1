From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Defining variables with default values in package arguments can lead to problems
Date: Sun, 07 Jul 2024 15:35:06 +0000
Message-ID: <309892.c2212487467@nixpkgs.nixlore.dev>
In-Reply-To: <309892@nixpkgs.nixlore.dev>
References: <309892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309892#issuecomment-2212487467
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Another idea](https://github.com/NixOS/nixpkgs/issues/204303#issuecomment-1403662186) that would also help remove splicing but requires extending the nix language:

```nix
{ lib # ← could be in a "platformIndependent" set instead of top level
, sources
, options =
    { enableFoo ? true
    , enableBar ? false
    }
, buildHost =
    { stdenv
    , cmake
    , sometool
    }
, hostTarget =
    { libfoo
    , libbar
    }
}:
stdenv.mkDerivation ...
```
