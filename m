From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nvidia: interim fix for open driver's nvidia-uvm softdep
Date: Tue, 13 Aug 2024 17:52:04 +0000
Message-ID: <334340.rc1715700820@nixpkgs.nixlore.dev>
In-Reply-To: <334340.rc1715687275@nixpkgs.nixlore.dev>
References: <334340@nixpkgs.nixlore.dev> <334340.rc1715687275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334340#discussion_r1715700820
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/video/nvidia.nix b/nixos/modules/hardware/video/nvidia.nix

That is a great point, in fact I think `nvidia_x11` too needs to be disentangled from `services.xserver` entirely, and also this guard we use in this PR should be more along the lines of `nvidia.enable && nvidia.open && cuda.enable`; xserver.enable and videoDrivers should be setting `nvidia.enable`, not whichever way around it is right now.

For the scope of this PR though, we should just respect whatever guard was in place.
