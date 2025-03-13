From: "volfyd" <volfyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] rocmPackages: 6.0.2 -> 6.3.3, and various ROCm build fixes and new packages
Date: Thu, 13 Mar 2025 15:37:02 +0000
Message-ID: <367695.c2721691958@nixpkgs.nixlore.dev>
In-Reply-To: <367695@nixpkgs.nixlore.dev>
References: <367695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367695#issuecomment-2721691958
X-GitHub-Login: volfyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In December @LunNova said

> Added exact GPU targets as pkgs.rocmPackages_6.gfx908, gfx1030 etc.
It's possible to replace rocmPackages_6 with one of these more specific package sets in an overlay.
Should help reduce times for rebuilds while testing changes or targeting a specific device.

Does this still work? I am getting an error:

```
       error: attribute 'gfx1100' missing
       at /nix/store/ys9liyxw3prxf2w4k2qzrs095chy41vk-source/overlays/default.nix:162:15:
          161|             rocmPackages_6 =
          162|               _prev.rocmPackages_6.gfx1100;
             |               ^
          163|
```
Edit: **Nevermind**, I saw my mistake in my own NixOS config.
