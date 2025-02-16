From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 24.02.0 -> 25.01.0
Date: Sun, 16 Feb 2025 13:23:33 +0000
Message-ID: <377536.c2661431577@nixpkgs.nixlore.dev>
In-Reply-To: <377536@nixpkgs.nixlore.dev>
References: <377536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377536#issuecomment-2661431577
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

poppler-glib fails to build
```
  424 |                     ff = FoFiTrueType::make((fontchar)font_data.data(), font_data.size());
      |                          ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/inkscape-1.4_2024-10-09_e7c3feb100/src/extension/internal/pdfinput/poppler-cairo-font-engine.cpp:48:
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:54:42: note: candidate: 'static std::unique_ptr<FoFiTrueType> FoFiTrueType::make(const unsigned char*, int, int)'
   54 |     static std::unique_ptr<FoFiTrueType> make(const unsigned char *fileA, int lenA, int faceIndexA);
      |                                          ^~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:54:42: note:   candidate expects 3 arguments, 2 provided
/build/inkscape-1.4_2024-10-09_e7c3feb100/src/extension/internal/pdfinput/poppler-cairo-font-engine.cpp:426:44: error: no matching function for call to 'FoFiTrueType::load(const char*)'
  426 |                     ff = FoFiTrueType::load(fileName.c_str());
      |                          ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:57:42: note: candidate: 'static std::unique_ptr<FoFiTrueType> FoFiTrueType::load(const char*, int)'
   57 |     static std::unique_ptr<FoFiTrueType> load(const char *fileName, int faceIndexA);
      |                                          ^~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:57:42: note:   candidate expects 2 arguments, 1 provided
/build/inkscape-1.4_2024-10-09_e7c3feb100/src/extension/internal/pdfinput/poppler-cairo-font-engine.cpp:449:40: error: no matching function for call to 'FoFiTrueType::make(fontchar, std::vector<unsigned char>::size_type)'
  449 |                 ff = FoFiTrueType::make((fontchar)font_data.data(), font_data.size());
      |                      ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:54:42: note: candidate: 'static std::unique_ptr<FoFiTrueType> FoFiTrueType::make(const unsigned char*, int, int)'
   54 |     static std::unique_ptr<FoFiTrueType> make(const unsigned char *fileA, int lenA, int faceIndexA);
      |                                          ^~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:54:42: note:   candidate expects 3 arguments, 2 provided
/build/inkscape-1.4_2024-10-09_e7c3feb100/src/extension/internal/pdfinput/poppler-cairo-font-engine.cpp:451:40: error: no matching function for call to 'FoFiTrueType::load(const char*)'
  451 |                 ff = FoFiTrueType::load(fileName.c_str());
      |                      ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:57:42: note: candidate: 'static std::unique_ptr<FoFiTrueType> FoFiTrueType::load(const char*, int)'
   57 |     static std::unique_ptr<FoFiTrueType> load(const char *fileName, int faceIndexA);
      |                                          ^~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:57:42: note:   candidate expects 2 arguments, 1 provided
/build/inkscape-1.4_2024-10-09_e7c3feb100/src/extension/internal/pdfinput/poppler-cairo-font-engine.cpp:517:48: error: no matching function for call to 'FoFiTrueType::make(fontchar, std::vector<unsigned char>::size_type)'
  517 |                         ff = FoFiTrueType::make((fontchar)font_data.data(), font_data.size());
      |                              ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:54:42: note: candidate: 'static std::unique_ptr<FoFiTrueType> FoFiTrueType::make(const unsigned char*, int, int)'
   54 |     static std::unique_ptr<FoFiTrueType> make(const unsigned char *fileA, int lenA, int faceIndexA);
      |                                          ^~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:54:42: note:   candidate expects 3 arguments, 2 provided
/build/inkscape-1.4_2024-10-09_e7c3feb100/src/extension/internal/pdfinput/poppler-cairo-font-engine.cpp:519:48: error: no matching function for call to 'FoFiTrueType::load(const char*)'
  519 |                         ff = FoFiTrueType::load(fileName.c_str());
      |                              ~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:57:42: note: candidate: 'static std::unique_ptr<FoFiTrueType> FoFiTrueType::load(const char*, int)'
   57 |     static std::unique_ptr<FoFiTrueType> load(const char *fileName, int faceIndexA);
      |                                          ^~~~
/nix/store/0525n0is6vpc25ijabyvhn6z4pw9bwzq-poppler-glib-25.01.0-dev/include/poppler/fofi/FoFiTrueType.h:57:42: note:   candidate expects 2 arguments, 1 provided
[ 10%] Built target gnm
```
We should at least build the packages in passthru.tests.
