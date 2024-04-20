From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ovftool: init at 4.6.2 for x86_64-darwin
Date: Sat, 20 Apr 2024 19:33:54 +0000
Message-ID: <289999.c2067763497@nixpkgs.nixlore.dev>
In-Reply-To: <289999@nixpkgs.nixlore.dev>
References: <289999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289999#issuecomment-2067763497
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caused master to stop evaluating: https://gist.github.com/GrahamcOfBorg/dc38895cdb4ce93d6752a77ad212dbb1

```
       error: attribute 'cxxabi' missing

       at /ofborg/checkout/2/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-2/pkgs/tools/virtualization/ovftool/default.nix:174:53:

          173|     change_args+=(-change /usr/lib/libSystem.B.dylib ${darwin.Libsystem}/lib/libSystem.B.dylib)
          174|     change_args+=(-change /usr/lib/libc++.1.dylib ${stdenv.cc.libcxx.cxxabi}/lib/libc++.1.dylib)
             |                                                     ^
          175|     change_args+=(-change /usr/lib/libiconv.2.dylib ${libiconv}/lib/libiconv.2.dylib)
```

I've reverted it in https://github.com/NixOS/nixpkgs/pull/305609.
