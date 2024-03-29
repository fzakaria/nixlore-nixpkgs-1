From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Fri, 29 Mar 2024 09:32:56 +0000
Message-ID: <298388.c2026945578@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2026945578
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was reading the llvm [documentation](https://llvm.org/docs/AMDGPUUsage.html#id115) for the upcoming generic targets and it doesn't look like that this patch will always work, for example:
![image](https://github.com/NixOS/nixpkgs/assets/24614168/75f738a7-560d-496b-b809-c47a405b95c1)
It looks like that some targets do not support some instructions, so they are not really compatible. So for example for rocblas with this patch if you are using a gfx1012 by default you will be using gfx1010 code, that includes some instructions that are not supported by gfx1012. It looks like this might cause some problems.
