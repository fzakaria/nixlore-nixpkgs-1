From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: UpdateUI: skip show logodlmopen steamui.so failed: /lib32/libcairo.so.2: undefined symbol: pixman_image_set_dither
Date: Fri, 25 Oct 2024 16:46:21 +0000
Message-ID: <351023.c2438306433@nixpkgs.nixlore.dev>
In-Reply-To: <351023@nixpkgs.nixlore.dev>
References: <351023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351023#issuecomment-2438306433
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that's definitely wrong. The stuff from `extraPackages32` needs to be 32-bit versions, i.e. `pkgs.pkgsi686Linux.gamescope`, etc. We've been brainstorming an assertion for that but Nvidia is kind of a problem for Complicated Reasons. Also, mesa should definitely not be there, and neither should libva or libvdpau.
