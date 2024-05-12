From: "RSWilli" <RSWilli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unknown Display 31" detected in latest kernel+wayland+nvidia
Date: Sun, 12 May 2024 11:30:16 +0000
Message-ID: <302059.c2106214954@nixpkgs.nixlore.dev>
In-Reply-To: <302059@nixpkgs.nixlore.dev>
References: <302059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/302059#issuecomment-2106214954
X-GitHub-Login: RSWilli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a chance to play around with this some more. I do think we should find a solution for this that just works OOTB. If the kernel param is the solution then it should be set automatically.

Users of other distros faced similar issues, that are all solved by the kernel param mentioned above:

* PopOS: https://www.reddit.com/r/pop_os/comments/1bvguqd/solvedfixfixed_extra_unknown_display_after_kernel/
* fedora: https://discussion.fedoraproject.org/t/nvidia-proprietary-drivers-boots-up-to-black-screen/84267
* Nvidia forums: https://forums.developer.nvidia.com/t/510-39-01-on-5-16-0-kernel-green-screen/200476/11
* Arch linux: https://bbs.archlinux.org/viewtopic.php?id=289629

All of the links point out the same thing: the nvidia drivers don't work with simpledrm, which is a new kernel feature that replaced an old framebuffer.

I searched nixpkgs and found the following commit that introduced simpledrm in NixOS: https://github.com/NixOS/nixpkgs/commit/1ed5df1e703135d2d6814a761ce67e6e8073af30 by @K900 (maybe you can help with this issue?)

The timeline seems to match, I created this issue a couple of days after the commit. (I suspect that this is the time it took to get merged into nixos-unstable)
