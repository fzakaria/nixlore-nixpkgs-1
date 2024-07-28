From: "kkoniuszy" <kkoniuszy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bitwig-studio: vulkan fails to create a GPU accelerated window surface (Solution: Don't use AMDVLK)
Date: Sun, 28 Jul 2024 14:42:45 +0000
Message-ID: <330577.c2254543090@nixpkgs.nixlore.dev>
In-Reply-To: <330577@nixpkgs.nixlore.dev>
References: <330577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330577#issuecomment-2254543090
X-GitHub-Login: kkoniuszy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, amdvlk usually has inferior performance and compatibility compared to radv. It would probably be best to disable `hardware.amdgpu.amdvlk.enable` and make wrapper scripts for applications that actually need amdvlk - you can just point them to amdvlk's icd via that environment variable. 

Using the NixOS config option will link the icd to /run/opengl-driver or something like that, which might cause problems for various applications that would be fine with radv.
