From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: fmsynth
Date: Fri, 24 Jan 2025 19:03:10 +0000
Message-ID: <373829.c2613198724@nixpkgs.nixlore.dev>
In-Reply-To: <373829@nixpkgs.nixlore.dev>
References: <373829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/373829#issuecomment-2613198724
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to make a derivation for the `ttl2c` though it requires deprecated Python 2 so you would have to do first:
```nix
  nixpkgs.config.permittedInsecurePackages = [
      # Python 2 is required for the “ttl2c”, its “waf” file is 10 years old.
      "python-2.7.18.8"
  ];
```
Here are the derivations:
```nix
  # Needed for “fmsynth”. “ttl2c” executable used to be provied by “lvtk”
  # package but since last update it’s not included anymore. Building “ttl2c”
  # as a standalone project here. Though it requires deprecated Python 2 since
  # its “waf” script is decade old.
  ttl2c = pkgs.stdenv.mkDerivation (finalAttrs: {
    pname = "ttl2c";
    version = "1.0.1-unstable-2018-06-12";

    src = pkgs.fetchFromGitHub {
      owner = "lvtk";
      repo = "ttl2c";
      rev = "b64e425f38399a0d18d1252694d6d6980c800841";
      hash = "sha256-Vy3UoMnr9SIMw0pZfyuLjDHf/Gzgn5g3V0fGTIypQyM=";
    };

    nativeBuildInputs = [
      pkgs.pkg-config
      pkgs.python27
      pkgs.wafHook
    ];

    buildInputs = [
      pkgs.boost
    ];

    meta = {
      description = "Turtle to header conversion utility for LV2 Plugin developers";
      mainProgram = "ttl2c";
      homepage = "https://github.com/lvtk/ttl2c";
      license = lib.licenses.gpl3;
      maintainers = with lib.maintainers; [];
    };
  });

  # Fixed “fmsynth” (adding missing “ttl2c” executable)
  fmsynth = pkgs.fmsynth.overrideAttrs (old: {
    buildInputs = old.buildInputs ++ [ ttl2c ];
  });
```
---

But it’s not the only problem to solve:
```
...
ttl2c fmsynth.ttl fmsynth.peg
g++ -c -o obj/fmsynth_lv2.o fmsynth_lv2.cpp -fPIC -std=c++11 -Wall -pedantic  -I../include -Ofast
fmsynth_lv2.cpp:22:10: fatal error: lvtk/plugin.hpp: No such file or directory
   22 | #include <lvtk/plugin.hpp>
      |          ^~~~~~~~~~~~~~~~~
compilation terminated.
```
The file is totally there under `include/lvtk-3.0/lvtk/plugin.hpp` path. Probably not properly included.
