From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] [WIP] noto-fonts: build from source
Date: Sun, 04 Aug 2024 18:32:20 +0000
Message-ID: <331341.rc1703339984@nixpkgs.nixlore.dev>
In-Reply-To: <331341.rc1699120351@nixpkgs.nixlore.dev>
References: <331341@nixpkgs.nixlore.dev> <331341.rc1699120351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331341#discussion_r1703339984
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sk/skia/package.nix b/pkgs/by-name/sk/skia/package.nix

> From what I know only the `/include` dir get added to the include flags and not `/include/$pname`, but what is common is that some library's put their headers under `/include/$name_chosen_by_lib`, but in this case, the include statement would need to look something like `#INCLUDE </$name_chosen_by_lib/a_header.h>`

I see what you mean, you're right on the convention. It _would_ be nice if skia headers were namespaced (`#include <skia/...>`), but they aren't.

Still, [other](https://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/graphics.scm?id=efb3e63a2293f92f4790f1e3b498113e1128d8d4#n2149) [distros](https://github.com/msys2/MINGW-packages/blob/fd5bb8378c3f11040f14b9be69f1348f64dc3816/mingw-w64-skia/skia.pc#L4) put skia header files under include/skia anyway. I think it's because skia headers include generic directory names ("core", "config", "docs", "svg"...) that would pollute the FHS (not sure about guix). We are not restricted by the FHS, but I'd still like to maintain consistency with other distros if possible.

> Not sure this change is a great idea, I know e.g. some browsers use skia.

> I tried compiling ladybird with that change, and it still worked

Indeed ladybird uses pkg-config, so it's going to work regardless of the headers' location. Other browsers vendor it.
