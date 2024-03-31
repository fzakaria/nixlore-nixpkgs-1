From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva segmentation faults on wayland
Date: Sun, 31 Mar 2024 00:43:06 +0000
Message-ID: <299818.c2028512640@nixpkgs.nixlore.dev>
In-Reply-To: <299818@nixpkgs.nixlore.dev>
References: <299818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/299818#issuecomment-2028512640
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Digging into this some more I traced the error back and found that there was a nullcheck removed from libva-utils, since [re-added](https://github.com/intel/libva/commit/eeebe59b36297b98f7e6550e1a6edd322e714d60).

When I add it back I trigger it 
```
[nix-shell:/data/nixpkgs/pkgs/development/libraries/libva/source/build]$ LD_LIBRARY_PATH=$PWD/va vainfo
Trying display: wayland
libva info: VA-API version 1.20.0
libva error: vaGetDriverNames() failed with invalid VADisplay
vaInitialize failed with error code 3 (invalid VADisplay),exit
```

I think the root cause for this is the `evdi` device showing up in `/dev/dri`, and for some reason taking the `card0` slot where it used to be `card1`. There seems to be more than a few complaints where multi-gpu system owners find software assuming `card0` has rendering abilities.
