From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: interim fix for open driver's nvidia-uvm softdep
Date: Tue, 13 Aug 2024 17:40:09 +0000
Message-ID: <334340.rc1715687275@nixpkgs.nixlore.dev>
In-Reply-To: <334340.patch.4548c3928621@nixpkgs.nixlore.dev>
References: <334340@nixpkgs.nixlore.dev> <334340.patch.4548c3928621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334340#discussion_r1715687275
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix

I was actually curious why the `services.xserver.enable` is there at all, since this class was refactored to split the datacenter driver and x11 driver into separate definitions.

My question is that if the `videoDrivers` is correctly set, which then causes the modules to be included in the build, does it make sense that setting `services.xserver.enable` to false makes it not load those kernel modules?
