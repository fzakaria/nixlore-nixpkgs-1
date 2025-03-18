From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virglrenderer: enable venus and DRM native context support
Date: Tue, 18 Mar 2025 14:51:38 +0000
Message-ID: <382283.r2694902546@nixpkgs.nixlore.dev>
In-Reply-To: <382283@nixpkgs.nixlore.dev>
References: <382283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382283#pullrequestreview-2694902546
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

![image](https://github.com/user-attachments/assets/5e059740-ae8e-4957-894b-d7c3ebf7ca68)

Testing VM:
```nix
{ nixpkgs
, testingDM ? "gdm" # "sddm" | "gdm"
, testingDE ? "gnome" # "plasma6" | "gnome"
, testingSession ? "gnome" # "gnome" | "plasma"
, testingWithAutoLogin ? true
}:

import "${nixpkgs}/nixos/tests/make-test-python.nix" ({ pkgs, lib, ... }: {
  name = "venus-test";

  nodes.machine = { pkgs, ... }: {
    imports = [
      "${nixpkgs}/nixos/tests/common/user-account.nix"
    ];

    virtualisation.qemu.options = [
      "-m 16G"
      "-vga none"
      "-device virtio-vga-gl,hostmem=8G,blob=true,venus=true"
      "-object memory-backend-memfd,id=mem1,size=16G"
      "-machine memory-backend=mem1"
      "-display gtk,gl=on"
    ];
    
    # Apply nixpkgs#382283
    virtualisation.qemu.package = lib.mkForce (pkgs.qemu.override {
      virglrenderer = pkgs.virglrenderer.overrideAttrs (prevAttrs: {
        buildInputs = prevAttrs.buildInputs ++ [ pkgs.vulkan-headers pkgs.vulkan-loader ];
        mesonFlags = prevAttrs.mesonFlags ++ [ (lib.mesonBool "venus" true) (lib.mesonOption "drm-renderers" "amdgpu-experimental,msm") ];
      });
    });

    environment.systemPackages = with pkgs; [
      vulkan-tools
      mesa-demos
      alacritty
    ];

    services.xserver = {
      enable = true;
      displayManager = {
        "${testingDM}".enable = true;
        autoLogin = {
          enable = testingWithAutoLogin;
          user = "alice";
        };
        defaultSession = testingSession;
      };
      desktopManager.${testingDE}.enable = true;
    };
  };

  # TODO: TODO
  testScript =
    ''
      start_all()
    '';
})
```

Reviewed-by: PedroHLC <PedroHLC@users.noreply.github.com>
