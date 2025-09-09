From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `fetchurl`: improve error messages
Date: Tue, 09 Sep 2025 03:18:36 +0000
Message-ID: <393136.c3268711663@nixpkgs.nixlore.dev>
In-Reply-To: <393136@nixpkgs.nixlore.dev>
References: <393136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393136#issuecomment-3268711663
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The last `toPretty` call here is broken:

```
       … from call site
         at /Users/emily/Developer/nixpkgs/pkgs/build-support/fetchurl/default.nix:194:70:
          193|     else
          194|       throw "fetchurl requires a hash for fixed-output derivation: ${lib.generators.toPretty urls_}";
             |                                                                      ^
          195|

       … while evaluating the value passed for the lambda argument
         at /Users/emily/Developer/nixpkgs/lib/generators.nix:524:5:
          523|   toPretty =
          524|     {
             |     ^
          525|       allowPrettyValues ? false,

       error: expected a set but found a list: [ "https://cmake.org/files/v4.1/cmake-4.1.1.tar.gz" ]
```
