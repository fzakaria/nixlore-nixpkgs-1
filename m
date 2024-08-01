From: "ElrohirGT" <ElrohirGT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] waveterm: init v0.7.6
Date: Thu, 01 Aug 2024 18:09:11 +0000
Message-ID: <330918.c2263667006@nixpkgs.nixlore.dev>
In-Reply-To: <330918@nixpkgs.nixlore.dev>
References: <330918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330918#issuecomment-2263667006
X-GitHub-Login: ElrohirGT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the problem! Turns out you need to change the `sourceRoot` attribute to `Wave.app`. Now it unpacks and installs correctly. The only problem I have now is that when I try to run the program from `result/Applications` it says it's corrupted...
https://github.com/user-attachments/assets/f4d10929-619f-4c11-b7fc-1d958ec42410

This happened to me before when I tried packaging Wave. I couldn't find other way that worked excepto for making the derivation _impure_ and unpacking it like this:
```
unpackPhase = ''
          runHook preUnpack

          # Since the .dmg is using APFS we can't use undmg.
          # I also tried to use _7zz but it corrupts the .app.
          /usr/bin/hdiutil attach $src
          cp -r "/Volumes/Wave ${version}-universal/Wave.app" .
          /usr/bin/hdiutil detach "/Volumes/Wave ${version}-universal"

          runHook postUnpack
        '';
```
After this changes I can successfully run the app from finder in the `result/Applications` folder after building the derivation.
