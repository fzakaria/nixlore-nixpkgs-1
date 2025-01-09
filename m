From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: don't specify spirv2dxil output if it's not built
Date: Thu, 09 Jan 2025 06:31:43 +0000
Message-ID: <371771.c2579273578@nixpkgs.nixlore.dev>
In-Reply-To: <371771@nixpkgs.nixlore.dev>
References: <371771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371771#issuecomment-2579273578
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're trying to make a minimal mesa, you probably have to overrideAttrs a bunch of other stuff too, so maybe just fix it that way instead of adding this back?

```nix
let
  pkgs = import ./. { };
  inherit (pkgs) lib;
in
((pkgs.mesa.override {
  galliumDrivers = [ "llvmpipe" ];
  vulkanDrivers = [ "swrast" ];
  libvdpau = null;
}).overrideAttrs (old: {
  outputs = lib.remove "spirv2dxil" old.outputs; # relevant line
  mesonFlags = old.mesonFlags ++ [
    (lib.mesonEnable "gallium-vdpau" false)
    (lib.mesonEnable "gallium-va" false)
    (lib.mesonEnable "gallium-xa" false)
    (lib.mesonBool "gallium-nine" false)
  ];
})).drivers
```
