From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking issue] `buildFHSEnv`-based derivations in nixpkgs often omit `version`
Date: Wed, 16 Oct 2024 03:35:05 +0000
Message-ID: <336576.c2415657349@nixpkgs.nixlore.dev>
In-Reply-To: <336576@nixpkgs.nixlore.dev>
References: <336576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/336576#issuecomment-2415657349
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a Bash one-liner that finds all files that use `buildFHSEnv` but don't contain `version`: `grep -Flr "buildFHSEnv" ./pkgs | xargs -d "\n" grep -FL version | sed 's/\(.*\)/- [ ] \1/g'`

And a checklist for sprinting:
- [x] ~~./pkgs/test/buildFHSEnv/default.nix~~ false positive(?)
- [x] ~~./pkgs/games/steam/fhsenv.nix~~ #359399 not helpful
- [x] ./pkgs/games/space-station-14-launcher/default.nix #359409
- [x] ./pkgs/games/shticker-book-unwritten/default.nix #359405
- [x] ./pkgs/games/heroic/fhsenv.nix #359407
- [x] ./pkgs/development/embedded/platformio/chrootenv.nix #359396
- [x] ./pkgs/development/embedded/arduino/arduino-core/chrootenv.nix #358738
- [x] ./pkgs/tools/package-management/appimage-run/default.nix #359930
- [x] ./pkgs/by-name/en/envision/package.nix #359408
- [x] ./pkgs/applications/blockchains/sparrow/fhsenv.nix #359397
- [x] ./pkgs/applications/misc/lutris/fhsenv.nix #359400
- [x] ./pkgs/applications/misc/bottles/fhsenv.nix #359406
