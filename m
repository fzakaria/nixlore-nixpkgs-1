From: "DaKingof" <DaKingof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: vulkan fails to create a GPU accelerated window surface (Solution: Don't use AMDVLK)
Date: Mon, 29 Jul 2024 06:52:23 +0000
Message-ID: <330577.c2255079423@nixpkgs.nixlore.dev>
In-Reply-To: <330577@nixpkgs.nixlore.dev>
References: <330577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330577#issuecomment-2255079423
X-GitHub-Login: DaKingof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, amdvlk usually has inferior performance and compatibility compared to radv. It would probably be best to disable `hardware.amdgpu.amdvlk.enable` and make wrapper scripts for applications that actually need amdvlk - you can just point them to amdvlk's icd via that environment variable.
> 
> Using the NixOS config option will link the icd to /run/opengl-driver or something like that, which might cause problems for various applications that would be fine with radv.

Ahh!!! That makes so much sense. I was using amdvlk to mess around with some local language models and never disabled those packages so I guess my system was defaulting to that. I'll definitely make some notes in my config to make sure I do this instead next time because I wasn't aware of the difference. This truly was a huge assist man. TYSM.
