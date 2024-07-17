From: "ishamf" <ishamf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Miso Sample app
Date: Wed, 17 Jul 2024 17:24:23 +0000
Message-ID: <313998.c2233824303@nixpkgs.nixlore.dev>
In-Reply-To: <313998@nixpkgs.nixlore.dev>
References: <313998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313998#issuecomment-2233824303
X-GitHub-Login: ishamf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got something similar, not entirely sure if it's the same issue or not.

Likely relevant part:

```
       … while evaluating a path segment
         at /nix/store/9r1vhvri4ba913g4vyg5jqrhg6pb9amn-source/pkgs/build-support/cc-wrapper/default.nix:151:12:
          150|     + (if nativeTools then ''
          151|       echo ${if targetPlatform.isDarwin then cc else nativePrefix} > $out/nix-support/orig-cc
             |            ^
          152|

       error: cannot coerce null to a string: null
```

Full trace: https://gist.github.com/ishamf/bd96b7a76cedb1a60bed0bcbe6ece449

It seems to point to [this line](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/default.nix#L360).

I'm using an M1 Mac. So I assume that `isDarwin` is true. So it seems `cc` is null?

At the top of the file I see [a few assertions](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/cc-wrapper/default.nix#L59-L60)

```
assert nativeTools -> !propagateDoc && nativePrefix != "";
assert !nativeTools -> cc != null && coreutils != null && gnugrep != null;
```

This seems to imply that `cc` should be used only if `nativeTools` is false. But the problem line uses it in this case. 

So it seems either the assertion or the code is wrong. Or there is a missing assertion regarding to isDarwin, and the values of `cc` and `nativeTools` need to be updated for Mac somewhere.

Unfortunately I'm not very familiar with Nix, so I can't check it further.
