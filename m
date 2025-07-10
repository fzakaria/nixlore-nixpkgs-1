From: "john-rodewald" <john-rodewald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jetbrains: 2025.1.1 -> 2025.1.5
Date: Thu, 10 Jul 2025 08:52:01 +0000
Message-ID: <419026.c3056398971@nixpkgs.nixlore.dev>
In-Reply-To: <419026@nixpkgs.nixlore.dev>
References: <419026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419026#issuecomment-3056398971
X-GitHub-Login: john-rodewald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can’t run this on `aarch64-darwin`. It seems like we’re not building an executable.

```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:ners/nixpkgs/jetbrains#jetbrains.rider
error: unable to execute '/nix/store/2vq0vsjbw65qpk0797h5pylcf5z02j94-rider-2025.1.4/bin/rider': Exec format error

lipo -archs /nix/store/2vq0vsjbw65qpk0797h5pylcf5z02j94-rider-2025.1.4/bin/rider
fatal error: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin/lipo: can't figure out the architecture type of: /nix/store/2vq0vsjbw65qpk0797h5pylcf5z02j94-rider-2025.1.4/bin/rider

file /nix/store/2vq0vsjbw65qpk0797h5pylcf5z02j94-rider-2025.1.4/bin/rider
/nix/store/2vq0vsjbw65qpk0797h5pylcf5z02j94-rider-2025.1.4/bin/rider: ASCII text
```

The same thing happens on `nixos-unstable`, so I’m not sure if that’s a regression.

```
NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/nixos-unstable#jetbrains.rider
error: unable to execute '/nix/store/djlaib6m807bk5yx19kfimmy4dhxb9za-rider-2025.1.2/bin/rider': Exec format error
```

(I edited my comment to update the logs once)
