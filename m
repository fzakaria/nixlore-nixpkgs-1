From: "sergv" <sergv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Foldingathome ROCM GPU Support
Date: Sat, 27 Apr 2024 20:34:36 +0000
Message-ID: <304868.c2081174976@nixpkgs.nixlore.dev>
In-Reply-To: <304868@nixpkgs.nixlore.dev>
References: <304868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/304868#issuecomment-2081174976
X-GitHub-Login: sergv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really know which package provides C++ standard library. One possibility seems to be the LLVM: [llvmPackages_17.libcxx](https://search.nixos.org/packages?channel=23.11&show=llvmPackages_17.libcxx&from=0&size=50&sort=relevance&type=packages&query=c%2B%2B+standard+library) with the default being [libcxx](https://search.nixos.org/packages?channel=23.11&from=0&size=50&sort=relevance&type=packages&query=libcxx).

If it's already in stdenv then it seems like it could be accessed via `pkgs.stdenv.cc.cc.lib` according to https://discourse.nixos.org/t/how-to-solve-libstdc-not-found-in-shell-nix/25458/15.

Overall I cannot really suggest a working way because I cannot test my suggestions so you'll need to find a way.
