From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `lilv`: `lilvmm.hpp` not including `lilv.h`
Date: Fri, 15 Nov 2024 03:28:56 +0000
Message-ID: <356061.c2477881008@nixpkgs.nixlore.dev>
In-Reply-To: <356061@nixpkgs.nixlore.dev>
References: <356061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/356061#issuecomment-2477881008
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh yeah sorry I forgot how this worked. Thanks for taking the time tho!

I did `find` a `.pc` file: `/nix/store/x21b1fmbwqpi94rb2l2p7lvqdh0smxzc-lilv-0.24.24-dev/lib/pkgconfig/lilv-0.pc`:
```
prefix=/nix/store/d071awgh0fhr0rz45kl7ngj2hcr1fh2f-lilv-0.24.24
includedir=/nix/store/x21b1fmbwqpi94rb2l2p7lvqdh0smxzc-lilv-0.24.24-dev/include
libdir=${prefix}/lib

Name: Lilv
Description: Library for hosting LV2 plugins
Version: 0.24.24
Requires: lv2 >=  1.18.2
Requires.private: serd-0 >=  0.30.10, sord-0 >=  0.16.15, sratom-0 >=  0.6.10, zix-0 >=  0.4.0
Libs: -L${libdir} -llilv-0
Libs.private: -ldl -lm
Cflags: -I${includedir}/lilv-0
```
Unlike the `pkgconfig` directory for other packages, this one's not getting symlinked to `/run/current-system/sw/lib/pkgconfig` for some reason (I think I'm getting this correctly). But it looks like doing an `export PKG_CONFIG_PATH=<the directory>` doesn't really do anything either (but i'm new to this so idrk)
