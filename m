From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gcc14, gfortran14, gnat14, gccgo14: init at 14.1.0
Date: Thu, 09 May 2024 12:38:51 +0000
Message-ID: <309788.c2102583672@nixpkgs.nixlore.dev>
In-Reply-To: <309788@nixpkgs.nixlore.dev>
References: <309788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309788#issuecomment-2102583672
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (By the way, `gnat{11,12,13}` also fails on x86_64-darwin on master)

gnat11 is failing because `CC` is set to `clang` instead of `gcc`. It needs the same `stdenv` override in `all-packages.nix` as gnat12 and gnat13. Once that’s set, it fails with the same error as gnat12 and gnat13.

```
configure: error: cannot compute suffix of object files: cannot compile
```

gnat sets `AS_FOR_TARGET` to `${gnat-bootstrap}/bin/gas`, but that path doesn’t exist. The gnat wrapper isn’t picking up `gas` from the special bintools it uses (`bintoolsDualAs`). However,  I wonder if the reasoning for using both assemblers holds anymore. x86_64-darwin now uses the clang assembler by default, so the issue with the GNU assembler in cctools should no longer be a problem.
