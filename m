From: "yjugl" <yjugl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox 120 crashing on WebGL on NixOS 23.05
Date: Fri, 24 Nov 2023 12:39:47 +0000
Message-ID: <269571.c1825621198@nixpkgs.nixlore.dev>
In-Reply-To: <269571@nixpkgs.nixlore.dev>
References: <269571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269571#issuecomment-1825621198
X-GitHub-Login: yjugl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hydra build log: https://hydra.nixos.org/build/242110774

This is the same root cause as described in [the Bugzilla issue](https://bugzilla.mozilla.org/show_bug.cgi?id=1861365) (originally for Ubuntu Firefox Beta PPA for 18.04 LTS). This is caused by building in such a way that `firefox` and `liblgpllibs.so` (and `libmozsandbox.so`) embed and export their own version of the code from libstdc++ (in particular `std::locale::_S_initialize`) instead of using dynamic linking to call into the code that is exported by `libstdc++.so`. It is unsafe to do that because of the `-Bsymbolic-functions` flag that is used to compile these binaries, and starting with Firefox 120 that results in a WebGL crash. For the Ubuntu Firefox Beta PPA this was caused by compiling with `-static-libstdc++` but we do not understand why this situation occurs for the NixOS 23.05 build at the moment. But it does occur (see screenshot below).

https://github.com/NixOS/nixpkgs/assets/6500833/9161002a-39ac-4a0c-90fd-0e65b214d95e

If someone knows how to ensure that `firefox` and `liblgpllibs.so` (and `libmozsandbox.so`) do not embed and export code for `std::locale::_S_initialize`, that should fix the crash (we should not see a `T` for `std::locale::_S_initialize` when using `nm -D` on these binaries, in fact we should not see it at all because this function is internal to the `libstdc++` implementation).
