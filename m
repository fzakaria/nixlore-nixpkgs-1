From: "cgmb" <cgmb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] rocmPackages: extend ISA compatibility
Date: Mon, 01 Apr 2024 19:11:43 +0000
Message-ID: <298388.c2030383224@nixpkgs.nixlore.dev>
In-Reply-To: <298388@nixpkgs.nixlore.dev>
References: <298388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298388#issuecomment-2030383224
X-GitHub-Login: cgmb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > 1. Do you want to upstream this?
> > 2. Is something like this is likely to land upstream?
> 
> I'll answer these two questions together: No to both. To my knowledge, AMD has already presented and upstreamed (to LLVM) [Generic Targets](https://github.com/llvm/llvm-project/pull/76955) as the once-and-for-all and robust solution to GPU compatibility issues. Therefore, they will not be accepting workaround patches like the ones presented in this PR.
> 
> Hi @cgmb. Sorry to ping you. If you could verify the info above, that would be appreciated. Thank you!

That is correct. I proposed these patches upstream and they were explicitly rejected in favour of pushing the compatibility logic into the compiler. I was consulted during the development of the LLVM generic targets and I agree that they are the better solution. However, it will be some time before generic targets are supported by the HIP runtime and the ROCm libraries.

I neither endorse nor condemn using these patches on NixOS. I supported merging them into Debian Unstable because the upstream solution would not be available in time for Ubuntu 24.04. I will drop them from Debian the next time the libamdhip64 soname is changed, if the upstream solution is available at that time.

Note that I have updated the patches slightly after reviewing the LLVM generic ISAs. The gfx1012 ISA is a superset of gfx1010, not equivalent to gfx1010.
