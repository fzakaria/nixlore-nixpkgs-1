From: "antheas" <antheas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] handheld-daemon: init at 1.1.0
Date: Sat, 30 Dec 2023 10:29:14 +0000
Message-ID: <277661.c1872500617@nixpkgs.nixlore.dev>
In-Reply-To: <277661@nixpkgs.nixlore.dev>
References: <277661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277661#issuecomment-1872500617
X-GitHub-Login: antheas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The controller issues you are describing stem from both the `hid_playstation` driver not being loaded and your system not having the proper udev rules. 

I think that is due to the path issue but maybe `/usr` is built in to the output path.

In any case, you need to reload the rules or reboot afterwards.
```bash
sudo udevadm control --reload-rules && sudo udevadm trigger
```

I would suggest bundling the playstation driver with nix if you include hhd, as that fixes both the touchpad of the controller in desktop mode and the mappings for the apps that do not support Dualsense natively (wine, browsers).

Note that the kernel input driver (which is loaded when `hid_playstation` is not available) handles Dualsense 5 correctly. But not Dualsense Edge.
