From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.granian: use jemalloc hook to fix aarch64-linux
Date: Wed, 04 Jun 2025 10:55:58 +0000
Message-ID: <410611.c2939564567@nixpkgs.nixlore.dev>
In-Reply-To: <410611@nixpkgs.nixlore.dev>
References: <410611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410611#issuecomment-2939564567
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe this PR broke paperless on `x86_64-linux` ([Hydra build 299156022](https://hydra.nixos.org/build/299156022)).
The `granian` binary is segfaulting on startup in `paperless-web.service`.

Bisecting the build of `nixosTests.paperless` in recent commits lead me here:
```
# first bad commit: [47e8569fbd1216e9c6ca1d63508828fabf322107] python313Packages.granian: use jemalloc hook to fix aarch64-linux (#410611)
```
  git bisect log```
# bad: [16a1c35a2420f66c4a98b3690bbdf72035b733ec] miniupnpc: 2.3.2 -> 2.3.3 (#413619)
# good: [ebcc1d6f281ceef7854bea032b65a5609ee45fad] paperless-ngx: 2.15.3 -> 2.16.1 (#408942)
git bisect start '--first-parent' 'heads/master' 'ebcc1d6f281ceef7854bea032b65a5609ee45fad'
# good: [a4ac6ea818d32969bf0b80d14c3a69378719f009] pretty-php: 0.4.93 -> 0.4.94 (#411933)
git bisect good a4ac6ea818d32969bf0b80d14c3a69378719f009
# good: [c51f96fa0bb092560221e08f7f9b78cbc083c39c] tailscale: 1.84.0 -> 1.84.1 (#412896)
git bisect good c51f96fa0bb092560221e08f7f9b78cbc083c39c
# good: [c51f96fa0bb092560221e08f7f9b78cbc083c39c] tailscale: 1.84.0 -> 1.84.1 (#412896)
git bisect good c51f96fa0bb092560221e08f7f9b78cbc083c39c
# bad: [64ab12ec0d0e208b3310169e78f422967d85e93e] hyprls: 0.6.0 -> 0.7.0 (#413313)
git bisect bad 64ab12ec0d0e208b3310169e78f422967d85e93e
# good: [5929de975bcf4c7c8d8b5ca65c8cd9ef9e44523e] libplacebo: revert `mpv`-breaking change (#412889)
git bisect good 5929de975bcf4c7c8d8b5ca65c8cd9ef9e44523e
# bad: [5db5bd097c8602f5362fea980ff1ce63cbd6391e] nixos/taler: explicitly specify configFile
git bisect bad 5db5bd097c8602f5362fea980ff1ce63cbd6391e
# good: [24a7de1f66851c6e1c00bd8fc1bb833318470c96] browsh: 1.8.2 -> 1.8.3 (#409247)
git bisect good 24a7de1f66851c6e1c00bd8fc1bb833318470c96
# good: [e2e964141638c581a4ba865504706bfd682f4c3f] veryl: 0.16.0 -> 0.16.1 (#413102)
git bisect good e2e964141638c581a4ba865504706bfd682f4c3f
# bad: [15ac042535151d48468783e3e0a2f66d88a6a2f0] itamae: update all gems to latest versions (#411165)
git bisect bad 15ac042535151d48468783e3e0a2f66d88a6a2f0
# good: [794ac26009e1cdb54d93ddba4b979f8a60ad3e83] changie: 1.21.1 -> 1.22.0 (#413090)
git bisect good 794ac26009e1cdb54d93ddba4b979f8a60ad3e83
# bad: [47e8569fbd1216e9c6ca1d63508828fabf322107] python313Packages.granian: use jemalloc hook to fix aarch64-linux (#410611)
git bisect bad 47e8569fbd1216e9c6ca1d63508828fabf322107
# good: [846f227fd63000bd045e99651c4acb16d142039c] maintainers: add max06 (#413015)
git bisect good 846f227fd63000bd045e99651c4acb16d142039c
# first bad commit: [47e8569fbd1216e9c6ca1d63508828fabf322107] python313Packages.granian: use jemalloc hook to fix aarch64-linux (#410611)
  ```
