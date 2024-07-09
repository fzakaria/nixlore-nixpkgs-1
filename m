From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadow: 4.14.6 -> 4.16.0
Date: Tue, 09 Jul 2024 21:37:28 +0000
Message-ID: <319655.c2218773396@nixpkgs.nixlore.dev>
In-Reply-To: <319655@nixpkgs.nixlore.dev>
References: <319655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319655#issuecomment-2218773396
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is the build randomly failing?
> 
> ```
> echo | /build/build/./gcc/xgcc -B/build/build/./gcc/  -E -dM - | \
>   sed -n -e 's/^#define \([^_][a-zA-Z0-9_]*\).*/\1/p' \
>          -e 's/^#define \(_[^_A-Z][a-zA-Z0-9_]*\).*/\1/p' | \
>   sort -u > tmp-macro_list
>       tokens bs:                                   OK
>       tokens lbs:                                  OK
>     n_number_real_garbage_after_e.json
>       decode:                                      OK
>       tokens bs:                                   OK
>       tokens lbs:                                  OK
>     n_number_real_with_invalid_utf8_after_e.json
>       decode:                                      OK
>       tokens bs:                                   OK
> cc1: error: no include path in which to search for stdc-predef.h
>       tokens lbs:                                  OK
>     n_number_real_without_fractional_part.json
>       decode:                                      OK
> /nix/store/r5d7s4y3r3q2s8xr4naih9s2is04lcxa-bash-5.2p26/bin/bash ../../gcc-13.3.0/gcc/../move-if-change tmp-macro_list macro_list
>       tokens bs:                                   OK
>       tokens lbs:                                  OK
>     n_number_starting_with_dot.json
>       decode:                                      OK
>       tokens bs:                                   OK
>       tokens lbs:                                  OK
>     n_number_with_alpha.json
>       decode:                                      OK
> echo timestamp > s-macro_list
>       tokens bs:                                   OK
>       tokens lbs:                                  OK
> ```

I suspect you are looking at mix of `aeson-tests` and `gcc` build logs (no `shadow` build here).

On `ofborg` I had to click to show all logs to get real `.drv` failure. I think it's this one:

> error: building of '/nix/store/38176amg8zgvrxgn8hlm3lyjx8anhr3y-python3.12-virtualenv-20.26.2.drv^out' from .drv file timed out after 3600 seconds
