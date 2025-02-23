From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lomiri.lomiri-system-settings-unwrapped: Fix ICU >74 compat, back out of ICU 76
Date: Sun, 23 Feb 2025 12:19:21 +0000
Message-ID: <383769.c2676830295@nixpkgs.nixlore.dev>
In-Reply-To: <383769@nixpkgs.nixlore.dev>
References: <383769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383769#issuecomment-2676830295
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Debian is reverting that commit because it breaks consumers of the pkg-config file that previously relied on i.e. `icu-i18n` propagating a dependency on `libicuuc`. After the commit, this is only the case when doing static linking, and users must also explicitly pull in `icu-uc` for linking to work.

(Example code here is a small tool [based on LSS code](https://gitlab.com/ubports/development/core/lomiri-system-settings/-/blob/41b59dcc15bcd9ad237ec65d178e410e2ab239ee/plugins/language/keyboard-layout.cpp#L45-50) that prints `$LANG` and the meaning of that value, in its native language)
```
↪ env LANG=en_GB.UTF-8 NIX_PATH=nixpkgs=$HOME/devel/nixpkgs nix-shell -p pkg-config icu75 --run '$CXX icu-test.cpp $(pkg-config --cflags --libs icu-i18n) -o icu-test && ./icu-test'
LANG: en_GB.UTF-8
ICU: English (United Kingdom)

↪ env LANG=en_GB.UTF-8 NIX_PATH=nixpkgs=$HOME/devel/nixpkgs nix-shell -p pkg-config icu76 --run '$CXX icu-test.cpp $(pkg-config --cflags --libs icu-i18n) -o icu-test && ./icu-test'
/nix/store/z1wjd7cjf8a1fz87x4rf37a3cxxs7j56-binutils-2.43.1/bin/ld: /tmp/ccliZCgi.o: undefined reference to symbol '_ZN6icu_768ByteSinkD2Ev'
/nix/store/z1wjd7cjf8a1fz87x4rf37a3cxxs7j56-binutils-2.43.1/bin/ld: /nix/store/b7887hgp1x8nx3r0r3f4jizdgqslkgbq-icu4c-76.1/lib/libicuuc.so.76: error adding symbols: DSO missing from command line
collect2: error: ld returned 1 exit status

↪ env LANG=en_GB.UTF-8 NIX_PATH=nixpkgs=$HOME/devel/nixpkgs nix-shell -p pkg-config icu76 --run '$CXX icu-test.cpp $(pkg-config --cflags --libs icu-i18n icu-uc) -o icu-test && ./icu-test'
LANG: en_GB.UTF-8
ICU: English (United Kingdom)
```

I guess it was easier for them to just revert this change instead of fixing all downstreams that were running into this issue.
