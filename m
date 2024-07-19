From: "socksy" <socksy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] friction-graphics: init at 1.0.0-rc.3
Date: Fri, 19 Jul 2024 23:31:35 +0000
Message-ID: <322957.rc1685139484@nixpkgs.nixlore.dev>
In-Reply-To: <322957.rc1681759368@nixpkgs.nixlore.dev>
References: <322957@nixpkgs.nixlore.dev> <322957.rc1681759368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322957#discussion_r1685139484
X-GitHub-Login: socksy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/friction-graphics/package.nix b/pkgs/by-name/fr/friction-graphics/package.nix
> @@ -0,0 +1,92 @@
> [...]
> +    "-DQSCINTILLA_LIBRARIES=libqscintilla2.so"
> +    "-G Ninja"
> +  ];
> +  patchPhase = ''
> +    sed -i 's|''${SKIA_SRC}/bin/gn)|${gn}/bin/gn)|' src/engine/CMakeLists.txt
> +    sed -i 's|fontconfig|${fontconfig.lib}/lib/libfontconfig.so|' src/cmake/friction-common.cmake
> +    grep -rl 'hb' | xargs sed -Ei 's/(["<])(hb.*\.h)/\1harfbuzz\/\2/'
> +  '';

I couldn't work out if the last one was possible to change to `substituteInPlace`. It's replacing all `#include <hb.h>` and `#include "hb.h"` to `#include <harfbuzz/hb.h>`, since it seems this is where the harfbuzz that's how to get the header in `harfbuzzFull`. I'm not sure if it's too bad if this doesn't loudly fail though — it would mean that `<hb.h>` is no longer being referenced.

I updated the first two however, thanks for the advice :+1:
