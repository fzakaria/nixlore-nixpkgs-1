From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] use botan3 in more places
Date: Mon, 15 Apr 2024 18:53:58 +0000
Message-ID: <298670.c2057594157@nixpkgs.nixlore.dev>
In-Reply-To: <298670@nixpkgs.nixlore.dev>
References: <298670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298670#issuecomment-2057594157
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

botan3 doesn't seem to work on darwin and keepassxc and rehex where before working on darwin...

```
/nix/store/ks5yv6c2ym66axghjyirnqd4vs5943zq-Libsystem-1238.60.2/include/CommonCrypto/CommonRandom.h:35:9: error: unknown type name 'CCCryptorStatus'
typedef CCCryptorStatus CCRNGStatus;
        ^
src/lib/rng/system_rng/system_rng.cpp:162:70: error: use of undeclared identifier 'kCCSuccess'
         if(::CCRandomGenerateBytes(output.data(), output.size()) != kCCSuccess) {
                                                                     ^
2 errors generated.
make: *** [Makefile:1061: build/obj/lib/rng_system_rng.o] Error 1
error: builder for '/nix/store/0bqayysm495lh4jjr2br9vb9alywrh96-botan-3.3.0.drv' failed with exit code 2;
```

Maybe new SDK?
