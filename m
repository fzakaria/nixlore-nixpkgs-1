From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11_beta: 535.43.02 -> 545.23.06
Date: Thu, 19 Oct 2023 16:35:00 +0000
Message-ID: <261675.c1771344938@nixpkgs.nixlore.dev>
In-Reply-To: <261675@nixpkgs.nixlore.dev>
References: <261675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261675#issuecomment-1771344938
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for completeness: Nvidia 545 beta broke our udev rules https://github.com/NVIDIA/egl-wayland/issues/72#issuecomment-1769595570
I think this is an upstream bug, but not sure how are there no other reports about this still, can't be bothered to test myself on other distros.
It can be resolved very easily in the nixos module, if they don't fix it upstream, the fix is to just replace that grep expression with the value of 195 or search for nvidiactl / nvidia-modeset / nvidia instead.
