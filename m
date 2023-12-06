From: "andresilva" <andresilva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] nixos/hardware/ipu6: update all related packages
Date: Wed, 06 Dec 2023 23:05:31 +0000
Message-ID: <268618.c1843830532@nixpkgs.nixlore.dev>
In-Reply-To: <268618@nixpkgs.nixlore.dev>
References: <268618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268618#issuecomment-1843830532
X-GitHub-Login: andresilva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't get `v4l2-relayd` to work unfortunately. I updated `v4l2loopback` (although it wasn't needed), and can get the camera to work by writing into the loopback device with gstreamer:
```
DEVICE=$(sudo v4l2loopback-ctl add -x 1 -n 'test')
export GST_PLUGIN_PATH=$(nix eval --raw --impure --expr 'let pkgs = import <nixpkgs> {}; in with pkgs; with gst_all_1; lib.makeSearchPathOutput "lib" "lib/gstreamer-1.0" [ gst-plugins-bad gst-plugins-base gst-plugins-good gstreamer.out icamerasrc-ipu6ep ]')
sudo -E gst-launch-1.0 icamerasrc buffer-count=7 ! video/x-raw,width=1280,height=720,framerate=30/1 ! videoconvert ! v4l2sink device=$DEVICE
```
The camera immediately starts recording (the led turns on), and works on firefox.
