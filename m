From: "jys1670" <jys1670@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: black/glitchy screen upon boot since https://github.com/NixOS/nixpkgs/pull/279789 with amd+nvidia GPUs in laptop
Date: Tue, 30 Jul 2024 18:19:39 +0000
Message-ID: <330379.c2258941385@nixpkgs.nixlore.dev>
In-Reply-To: <330379@nixpkgs.nixlore.dev>
References: <330379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330379#issuecomment-2258941385
X-GitHub-Login: jys1670
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found `FW_LOADER` solution through a comparison of NixOS and Arch kernel configurations (and plenty of rebuilds 🥲). Arch has `FW_LOADER` set to yes, so this issue is probably about NixOS lacking something in config.
Could you try a kernel with an independent configuration, like `linux_cachyos` from [Nyx](https://github.com/chaotic-cx/nyx)? Make sure to add the cache first to avoid rebuilds.
Also, there are some special patches for nvidia in Arch: https://github.com/NixOS/nixpkgs/pull/279789#issuecomment-2108672195. It could be related.
Either way, I can't really help much here, since I don't have amd + nvidia machine, and intel + nvidia muxless laptop works fine for me (both sync/offload modes with proprietary driver on KDE Plasma).
