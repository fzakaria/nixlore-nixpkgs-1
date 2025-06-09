From: "Forthoney" <Forthoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-x11-570.144-6.15.drv: fatal error: nv-dmabuf.h: No such file or directory
Date: Mon, 09 Jun 2025 14:33:13 +0000
Message-ID: <412299.c2955980698@nixpkgs.nixlore.dev>
In-Reply-To: <412299@nixpkgs.nixlore.dev>
References: <412299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/412299#issuecomment-2955980698
X-GitHub-Login: Forthoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to manually use a patched version of `575.57.08` and got it working on `25.05`. Here's what I have in my `hardware-configuration.nix`
```nix
let
  gpl_symbols_linux_615_patch = pkgs.fetchpatch {
    url = "https://github.com/CachyOS/kernel-patches/raw/914aea4298e3744beddad09f3d2773d71839b182/6.15/misc/nvidia/0003-Workaround-nv_vm_flags_-calling-GPL-only-code.patch";
    hash = "sha256-YOTAvONchPPSVDP9eJ9236pAPtxYK5nAePNtm2dlvb4=";
    stripLen = 1;
    extraPrefix = "kernel/";
  };
in
  {
    # ...
    hardware.nvidia.package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
      version = "575.57.08";
      openSha256 = "sha256-DOJw73sjhQoy+5R0GHGnUddE6xaXb/z/Ihq3BKBf+lg=";
      sha256_64bit = "sha256-KqcB2sGAp7IKbleMzNkB3tjUTlfWBYDwj50o3R//xvI=";
      settingsSha256 = "sha256-AIeeDXFEo9VEKCgXnY3QvrW5iWZeIVg4LBCeRtMs5Io=";
      persistencedSha256 = "sha256-Len7Va4HYp5r3wMpAhL4VsPu5S0JOshPFywbO7vYnGo=";
      usePersistenced = true;
      patches = [ gpl_symbols_linux_615_patch ];
    };
}
```
I saw that just updating the version to `575.57.08` was insufficient since I was still getting an error about GPL symbols. So, I looked at #412157, which had, in addition to using `575.57.08`, a patch applied to get around this issue.
