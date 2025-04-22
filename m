From: "quyse" <quyse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wine: wineWowPackages.stable consistently crashes on startup with Unhandled page fault
Date: Tue, 22 Apr 2025 16:22:24 +0000
Message-ID: <399714.c2821850061@nixpkgs.nixlore.dev>
In-Reply-To: <399714@nixpkgs.nixlore.dev>
References: <399714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399714#issuecomment-2821850061
X-GitHub-Login: quyse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SFrijters Yeah it took my server a whole day to do bisect. If it helps, here's my bisect log:
```
git bisect start
# status: waiting for both good and bad commits
# good: [18dd725c29603f582cf1900e0d25f9f1063dbf11] stuntrally: fix build pin boost (#395959)
git bisect good 18dd725c29603f582cf1900e0d25f9f1063dbf11
# status: waiting for bad commit, 1 good commit known
# bad: [ebe4301cbd8f81c4f8d3244b3632338bbeb6d49c] rkflashtool: 5.1 -> 6.1 (#399264)
git bisect bad ebe4301cbd8f81c4f8d3244b3632338bbeb6d49c
# bad: [1116fd8d3e903850fd6818098498b387ff58bea7] python312Packages.unearth: 0.17.3 -> 0.17.5 (#398220)
git bisect bad 1116fd8d3e903850fd6818098498b387ff58bea7
# bad: [e5969f0f60e80ce013af1d1c6d5770c7bc99d53b] python3Packages.azure-identity: 1.19.0 -> 1.21.0
git bisect bad e5969f0f60e80ce013af1d1c6d5770c7bc99d53b
# bad: [2eb139f8cea95b059df3b1875ab8ce0417917d92] SDL2: point alias to sdl2-compat (#393386)
git bisect bad 2eb139f8cea95b059df3b1875ab8ce0417917d92
# bad: [2888972b4f11eeb5f3d0d54a002c65709baf6d55] postgresql: fix tclSupport with strictDeps
git bisect bad 2888972b4f11eeb5f3d0d54a002c65709baf6d55
# good: [2c0a4f5021f6f82d357e81ea15ba8fceaf069732] python312Packages.numpy: 2.2.3 -> 2.2.4
git bisect good 2c0a4f5021f6f82d357e81ea15ba8fceaf069732
# good: [b759eafff641d50d5275da39c7962771ecdbebca] nodejs: fix cross compilation for non-emulatable platforms
git bisect good b759eafff641d50d5275da39c7962771ecdbebca
# good: [157cb19435d286387a1090cdad02cdef3f194456] {buildNpmPackage,node-gyp}: fix cross builds (#387729)
git bisect good 157cb19435d286387a1090cdad02cdef3f194456
# good: [fb67c77244754e4aefe1372629929b7dd7fee54b] Merge staging-next into staging
git bisect good fb67c77244754e4aefe1372629929b7dd7fee54b
# bad: [39337618bb16b26f9504b3e8e7b21d875d4ec03f] postgresql: use meta.availableOn for linux-pam
git bisect bad 39337618bb16b26f9504b3e8e7b21d875d4ec03f
# bad: [4b631f71010404223d48c87cd042b4de1d67b095] expat: 2.6.4 -> 2.7.0 (#390052)
git bisect bad 4b631f71010404223d48c87cd042b4de1d67b095
# bad: [102f4b0e09a3e4bd68046253ca058d2c229bb6ec] expat: 2.6.4 -> 2.7.0
git bisect bad 102f4b0e09a3e4bd68046253ca058d2c229bb6ec
# first bad commit: [102f4b0e09a3e4bd68046253ca058d2c229bb6ec] expat: 2.6.4 -> 2.7.0
```
The initial range (good: 18dd725c29603f582cf1900e0d25f9f1063dbf11, bad: ebe4301cbd8f81c4f8d3244b3632338bbeb6d49c) is just the tip of the master branch a day apart (April 19th and 20th) from my CI server when it noticed the breakage. Not sure how to compare them with your range, the nixpkgs' commit graph is too complicated.
