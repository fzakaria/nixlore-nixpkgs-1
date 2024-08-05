From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu - radv is not a conformant Vulkan implementation,testing use only.
Date: Mon, 05 Aug 2024 04:16:13 +0000
Message-ID: <330899.c2268139368@nixpkgs.nixlore.dev>
In-Reply-To: <330899@nixpkgs.nixlore.dev>
References: <330899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330899#issuecomment-2268139368
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please try something simpler than Godot to test Vulkan generally works such as vkcube. It might be doing something more fancy than regular instance creation; perhaps refusing to use non-compliant drivers. Make sure `vkcube` doesn't fall back to lavapipe (software renderer) though.

Do not use AMDVLK (like, generally) and especially not on old GPUs. AMD does not support these cards anymore and you're increasingly unlikely to see support for them working in newer versions of their official drivers.  
The only upside of AMDVLK is that it has a slight edge over RADV in ray-tracing but that doesn't matter if half of your games don't work properly and break in confusing ways. Also, your ancient cards can't do RT to begin with so that's a moot point anyways.  
If you have AMDVLK enabled and don't exactly know what you're doing, please disable it immediately.

RADV (mesa) does support these old cards but doesn't always implement all features. See for instance https://www.phoronix.com/news/RADV-NGG-RDNA3-ESO-Option where `VK_EXT_shader_object` wasn't implemented for your class of card.  
It being marked as non-conformant would be news to me though. It was even officially VK 1.2 conformant with the R9 390 and a selection of similarly old cards back in 2022 (it's on the Khronos site). Either Mesa developers have decided to also no longer fully support it or this is a bug in mesa.

I currently don't see any evidence that this is a bug in NixOS however, so I'm going to close this. Feel free to continue discussing but the proper channel for this would probably be the [Mesa issue tracker](https://gitlab.freedesktop.org/mesa/mesa/-/issues).
