From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gromacs: builds possibly non-deterministic, pick up builder's cpu features
Date: Tue, 28 Nov 2023 10:10:33 +0000
Message-ID: <270525.c1829499962@nixpkgs.nixlore.dev>
In-Reply-To: <270525@nixpkgs.nixlore.dev>
References: <270525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270525#issuecomment-1829499962
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I do see some avx instructions in the diff between the two linked Hydra builds: https://gist.github.com/SomeoneSerge/44c735db023bb22388dced33981c23af
> 
> EDIT: sse: https://gist.github.com/SomeoneSerge/f88ffa195b49a3e808bde7feccc45e38

Hm, curious. Any idea why I am not seeing any AVX assembler instructions? :grimacing: Would be very helpful for checking in the future.

But Gromac's Cmake has a lot of hints for autodetection, yeah :/
See here https://github.com/gromacs/gromacs/blob/6021274691c179db96a7afeb5a9ff04d13fbf647/cmake/gmxManageSimd.cmake#L128
and here https://github.com/gromacs/gromacs/blob/6021274691c179db96a7afeb5a9ff04d13fbf647/cmake/gmxDetectSimd.cmake

I've just skimmed over it. I've no idea yet which flag to actually change :smile:
