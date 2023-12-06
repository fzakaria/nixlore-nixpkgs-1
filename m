From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Wed, 06 Dec 2023 20:04:54 +0000
Message-ID: <268618.c1843608223@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1843608223
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After exposing the libraries through `LD_LIBRARY_PATH` I was able to get the camera working when using `gst-launch-1.0`. This is shitty but I don't know what else to do, the Arch package is doing the same thing (https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=intel-ipu6-camera-hal-git#n47).
```
    environment.sessionVariables.LD_LIBRARY_PATH = [
      "${pkgs.ipu6-camera-bins}/lib/${ipuTarget.${cfg.platform}}"
    ];
```
Tested with:
```
export GST_PLUGIN_PATH=$(nix eval --raw --impure --expr 'let pkgs = import <nixpkgs> {}; in with pkgs; with gst_all_1; lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [ gst-plugins-bad gst-plugins-base gst-plugins-good gstreamer.out icamerasrc-ipu6ep ]')
sudo -E gst-launch-1.0 icamerasrc buffer-count=7 ! video/x-raw,format=NV12,width=1280,height=720 ! videoconvert ! waylandsink
```
(taken from https://github.com/intel/icamerasrc/tree/icamerasrc_slim_api#pipeline-examples)

Still not working through v4l2-relayd though. Will look into it next.

(I also have a bunch of other small cleanups that I can commit to this PR)
