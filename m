From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fex: init module
Date: Sat, 20 Dec 2025 02:03:24 +0000
Message-ID: <379544.c3677216513@nixpkgs.nixlore.dev>
In-Reply-To: <379544@nixpkgs.nixlore.dev>
References: <379544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379544#issuecomment-3677216513
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does patchelf in aarch64-linux works for x86_64-linux elf libraries .e.g thouse GuestThunks? Should Works.

Got most things work under legacyPackages.x86_64-linux.mesa-demos when configured with 
```
  virtualisation.fex = {
    enable = true;
    addToNixSandbox = false;
    extraPackages =
      ps: with ps; [
        stdenv.cc.cc
        xorg.libX11
        xorg.libxcb
        xorg.libXrandr
        xorg.libXrender
        xorg.xorgproto
      ];
    guestPackageSets = [ inputs.nixpkgs.legacyPackages.x86_64-linux ];
  };
```
while also
```
cp $guestPath/libVDSO-guest.so $out/$guestPath 
```
in wrapThunk of fex module

however vulkaninfo from  legacyPackages.x86_64-linux.vulkan-tools still segfault
