From: "JuxGD" <JuxGD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wayland Plasma 6 not working since rebuilding after NVIDIA driver update and flake update, says Xwayland has crashed
Date: Tue, 19 Nov 2024 15:05:12 +0000
Message-ID: <357152.c2485971179@nixpkgs.nixlore.dev>
In-Reply-To: <357152@nixpkgs.nixlore.dev>
References: <357152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357152#issuecomment-2485971179
X-GitHub-Login: JuxGD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I'm pretty sure I switched to 560, which was my plan, and actually, `nvidia-smi` said I was on 560 as well. Checks out because apparently [stable downloads latest in my computer](https://github.com/NixOS/nixpkgs/blob/5e4fbfb6b3de1aa2872b76d49fafc942626e2add/pkgs/os-specific/linux/nvidia-x11/default.nix#L39), and latest is [560](https://github.com/NixOS/nixpkgs/blob/5e4fbfb6b3de1aa2872b76d49fafc942626e2add/pkgs/os-specific/linux/nvidia-x11/default.nix#L50-L58)

The reason I was on 535 was because according to the wiki there was some kind of bug with the newer graphics cards (I believe [this page](https://nixos.wiki/wiki/Nvidia) has the details), but that part got removed in the [updated page](https://wiki.nixos.org/wiki/NVIDIA) so I assumed it was ok now so I switched to 560

Anyway, I tried using legacy_535 and the result was the same, sadly. I also specified nvidiaPackages.latest just to be safe, but nothing changed.

I also tried something that I should've tried earlier, and went back to using the Gentoo fix thing as described in the old wiki page, that I mentioned earlier, as well set `open` to `false` (that's also something I changed):
```
hardware.nvidia.package = let
  rcu_patch = pkgs.fetchpatch {
    url = "https://github.com/gentoo/gentoo/raw/c64caf53/x11-drivers/nvidia-drivers/files/nvidia-drivers-470.223.02-gpl-pfn_valid.patch";
    hash = "sha256-eZiQQp2S/asE7MfGvfe6dA/kdCvek9SYa/FFGp24dVg=";
  };
in config.boot.kernelPackages.nvidiaPackages.mkDriver {
  version = "535.154.05";
  sha256_64bit = "sha256-fpUGXKprgt6SYRDxSCemGXLrEsIA6GOinp+0eGbqqJg=";
  sha256_aarch64 = "sha256-G0/GiObf/BZMkzzET8HQjdIcvCSqB1uhsinro2HLK9k=";
  openSha256 = "sha256-wvRdHguGLxS0mR06P5Qi++pDJBCF8pJ8hr4T8O6TJIo=";
  settingsSha256 = "sha256-9wqoDEWY4I7weWW05F4igj1Gj9wjHsREFMztfEmqm10=";
  persistencedSha256 = "sha256-d0Q3Lk80JqkS1B54Mahu2yY/WocOqFFbZVBh+ToGhaE=";
  patches = [ rcu_patch ];
};

hardware.nvidia.open = false;
```
But that also didn't work. 

I did a `sudo journalctl -b -p warning` in `tty3`, and [here's the file](https://github.com/user-attachments/files/17817061/crashlog.txt). I don't know how to read any of it though.
