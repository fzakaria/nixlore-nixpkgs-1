From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] attic-client: init at unstable-2024-02-08
Date: Tue, 26 Mar 2024 19:31:52 +0000
Message-ID: <274481.c2021307324@nixpkgs.nixlore.dev>
In-Reply-To: <274481@nixpkgs.nixlore.dev>
References: <274481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274481#issuecomment-2021307324
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello!
Unfortunately, looks like the ofborg evaluation is failing on [my PR](https://github.com/NixOS/nixpkgs/pull/299274) (ofborg-eval check) because of an error on the attic-client package:

```log
       error: attribute 'cxxabi' missing

       at /ofborg/checkout/1/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-4/pkgs/by-name/at/attic-client/package.nix:47:24:

           46|   env = lib.optionalAttrs stdenv.cc.isClang {
           47|     NIX_LDFLAGS = "-l${stdenv.cc.libcxx.cxxabi.libName}";
             |                        ^
           48|   };
```

https://gist.github.com/GrahamcOfBorg/71643bc5b784eb2a999dd94c7e2209fc

Do you have an idea why?
