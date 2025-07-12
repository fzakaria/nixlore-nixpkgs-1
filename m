From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] poppler: 25.05.0 -> 25.07.0
Date: Sat, 12 Jul 2025 14:41:01 +0000
Message-ID: <424609.c3065598039@nixpkgs.nixlore.dev>
In-Reply-To: <424609@nixpkgs.nixlore.dev>
References: <424609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424609#issuecomment-3065598039
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inkscape fails to build with

```

inkscape> [381/1121] Building CXX object src/CMakeFiles/inkscape_base.dir/extension/internal/pdfinput/svg-builder.cpp.o
inkscape> /build/inkscape-1.4.2_2025-05-08_ebf0e940d0/src/extension/internal/pdfinput/svg-builder.cpp: In member function 'Inkscape::XML::Node* Inkscape::Extension::Internal::SvgBuilder::_createImage(Stream*, i:
inkscape> /build/inkscape-1.4.2_2025-05-08_ebf0e940d0/src/extension/internal/pdfinput/svg-builder.cpp:2035:28: warning: ignoring return value of 'bool ImageStream::reset()', declared with attribute 'nodiscard' ]
inkscape>  2035 |         image_stream->reset();
inkscape>       |         ~~~~~~~~~~~~~~~~~~~^~
inkscape> In file included from /nix/store/9izqbypbvx6vvdyay9269vz8jhrfvw4b-poppler-glib-25.06.0-dev/include/poppler/Object.h:605,
inkscape>                  from /nix/store/9izqbypbvx6vvdyay9269vz8jhrfvw4b-poppler-glib-25.06.0-dev/include/poppler/GfxState.h:44,
inkscape>                  from /nix/store/9izqbypbvx6vvdyay9269vz8jhrfvw4b-poppler-glib-25.06.0-dev/include/poppler/Gfx.h:40,
inkscape>                  from /build/inkscape-1.4.2_2025-05-08_ebf0e940d0/src/extension/internal/pdfinput/svg-builder.h:30,
inkscape>                  from /build/inkscape-1.4.2_2025-05-08_ebf0e940d0/src/extension/internal/pdfinput/svg-builder.cpp:17:
inkscape> /nix/store/9izqbypbvx6vvdyay9269vz8jhrfvw4b-poppler-glib-25.06.0-dev/include/poppler/Stream.h:474:24: note: declared here
inkscape>   474 |     [[nodiscard]] bool reset();
inkscape>       |                        ^~~~~
inkscape> /build/inkscape-1.4.2_2025-05-08_ebf0e940d0/src/extension/internal/pdfinput/svg-builder.cpp:2061:28: warning: ignoring return value of 'bool ImageStream::reset()', declared with attribute 'nodiscard' ]
inkscape>  2061 |         image_stream->reset();
inkscape>       |         ~~~~~~~~~~~~~~~~~~~^~
inkscape> /nix/store/9izqbypbvx6vvdyay9269vz8jhrfvw4b-poppler-glib-25.06.0-dev/include/poppler/Stream.h:474:24: note: declared here
inkscape>   474 |     [[nodiscard]] bool reset();
inkscape>       |                        ^~~~~
inkscape> ninja: build stopped: subcommand failed.
```
