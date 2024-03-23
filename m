From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] handbrake: 1.6.1 -> 1.7.3
Date: Sat, 23 Mar 2024 02:11:56 +0000
Message-ID: <297984.c2016308358@nixpkgs.nixlore.dev>
In-Reply-To: <297984@nixpkgs.nixlore.dev>
References: <297984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297984#issuecomment-2016308358
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like darwin requires `xcrun` added to nativeBuildInputs. 
Something like this probably.
```nix
++ lib.optionals (stdenv.isDarwin) [
    xcbuild.xcrun
  ]
```

EDIT: looks like it needs more. i'll try and fix it up for darwin and paste my patch here for you. 

```bash
xcrun metal -O2 -std=macos-metal2.4 -c -frecord-sources ../libhb/platform/macosx/shaders/bwdif_vt.metal -o libhb/platform/macosx/shaders/bwdif_vt.air;
       > /nix/store/hbxknmypkd2lb0az1mvalxv99qs6yk2w-xcodebuild-0.1.2-pre/bin/xcrun: line 42: exec: metal: not found
```
