From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fmsynth
Date: Fri, 24 Jan 2025 19:23:53 +0000
Message-ID: <373829.c2613230415@nixpkgs.nixlore.dev>
In-Reply-To: <373829@nixpkgs.nixlore.dev>
References: <373829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373829#issuecomment-2613230415
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patching it further doesn’t help:
```nix
  fmsynth = pkgs.fmsynth.overrideAttrs (old: {
    buildInputs = old.buildInputs ++ [ ttl2c ];

    postPatch = ''
      ${old.postPatch or ""}
      cp -r -- ${pkgs.lib.escapeShellArg "${pkgs.lvtk}/include/lvtk-3.0/lvtk"} include
      sed -i 's/-std=c++11/-std=c++14/g' lv2/GNUmakefile
    '';
  });
```
```
g++ -c -o obj/fmsynth_lv2.o fmsynth_lv2.cpp -fPIC -std=c++14 -Wall -pedantic  -I../include -Ofast
fmsynth_lv2.cpp:27:53: error: 'URID' is not a member of 'lvtk'
   27 | struct FMSynth : public lvtk::Plugin<FMSynth, lvtk::URID<true>>
      |                                                     ^~~~
fmsynth_lv2.cpp:27:53: error: 'URID' is not a member of 'lvtk'
fmsynth_lv2.cpp:27:58: error: template argument 2 is invalid
   27 | struct FMSynth : public lvtk::Plugin<FMSynth, lvtk::URID<true>>
      |                                                          ^~~~
fmsynth_lv2.cpp:27:62: error: expected '{' before '>' token
   27 | struct FMSynth : public lvtk::Plugin<FMSynth, lvtk::URID<true>>
      |                                                              ^~
fmsynth_lv2.cpp:27:62: error: expected unqualified-id before '>' token
fmsynth_lv2.cpp:130:33: error: incomplete type 'FMSynth' used in nested name specifier
  130 | int fmsynth_register = FMSynth::register_class("git://github.com/Themaister/fmsynth");
      |                                 ^~~~~~~~~~~~~~
make: *** [GNUmakefile:58: obj/fmsynth_lv2.o] Error 1
```
It seems the newer lvtk is no longer compatible with fmsynth?
