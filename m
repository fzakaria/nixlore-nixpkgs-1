From: "Slime90" <Slime90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add GPU support to btop
Date: Thu, 21 Mar 2024 15:40:18 +0000
Message-ID: <297487.c2012694752@nixpkgs.nixlore.dev>
In-Reply-To: <297487@nixpkgs.nixlore.dev>
References: <297487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297487#issuecomment-2012694752
X-GitHub-Login: Slime90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>     1. [btop: enable ROCm support #296468](https://github.com/NixOS/nixpkgs/pull/296468) uses the shared library instead; does that work for you?
> 

No, it did not work for me on my ryzen 6000 series laptop APU w/ integrated zen amdgpu. Its launches and the GPU option is in the menu, but it errors when trying to add gpu0 to the layout. Others had mentioned in issues submitted to the btop repo that this could happen when the shared/dynamic library was not present or readable by btop. This is why I tried the static linked option. 

I can try the above test again on a system with a dedicated firepro card, in case this is an issue specifically with the zen APU GPU.

>     2. Upstream is broken/uses README instead of `find_package` to locate `rocm_smi_lib`: https://github.com/aristocratos/btop/blob/c767099d765b0094c50b8c66030aeacff26f56ef/README.md?plain=1#L383-L387

Does getting the static linking build method result in a fix for the upstream being broken in this way?
