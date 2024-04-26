From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vfkit: init at 0.5.0
Date: Fri, 26 Apr 2024 14:07:15 +0000
Message-ID: <306438.c2079468301@nixpkgs.nixlore.dev>
In-Reply-To: <306438@nixpkgs.nixlore.dev>
References: <306438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/306438#issuecomment-2079468301
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This package doesn't work in it's current state
> > ```
> > podman machine start
> > Starting machine "podman-machine-default"
> > Error: vfkit exited unexpectedly with exit code 1
> > ```
> 
> This can happen if `codesign --entitlements vf.entitlements -f -s - $out/bin/vfkit` did not run as expected. Can you check `codesign -dv --entitlements - $(which vfkit)` ?

This is the contents

```
codesign -dv --entitlements - $(which vfkit)
Executable=/nix/store/xbl73v9ma2s96sgf6z0mazdsmp736k2w-vfkit-0.5.0/bin/vfkit
Identifier=vfkit
Format=Mach-O thin (arm64)
CodeDirectory v=20400 size=89918 flags=0x2(adhoc) hashes=2805+2 location=embedded
Signature=adhoc
Info.plist=not bound
TeamIdentifier=not set
Sealed Resources=none
Internal requirements count=0 size=12
```
