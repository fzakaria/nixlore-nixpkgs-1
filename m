From: "yannham" <yannham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Tue, 14 Nov 2023 16:48:52 +0000
Message-ID: <267247.c1810677403@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1810677403
X-GitHub-Login: yannham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge thanks a lot for your input! I'm not drawing any conclusion here, and you guys are the experts, but I wonder: how is the openGL driver different from cuda_compat? Because I believe your recommendation/alternative way of reaching all CUDA packages could apply to linking to the openGL driver as well. That is, instead of using `autoAddOpenglRuntimeHook`, we could also add it to the build inputs of each and every CUDA-enabled package.

I can only guess, but I suppose it wasn't done this way because:

1. Absolutely each and every CUDA-enabled package needs to have access to the driver at runtime. So there seems to be no exception.
2. Thus, it's error-prone to rely on maintainers' discipline not to forget to patch binary XXX
3. Maybe something related to `dlopen` being sneaky as well, making a point similar to 2. even more annoying, because we could need to patch the build inputs of package using CUDA more indirectly through `dlopen`?

Are those assumptions somehow remotely correct? And if they are, is there anything differentiating `cuda_compat` from the openGL driver in this respect? Because I feel whatever strategy is deemed the best, we should probably apply _the same_ to both cuda_compat's  and classic drivers.

As a side-question, if you think patching build inputs is still the way to go, it sounds like a bigger change: if this PR works as it is with a very minimal change, would that be reasonable as a first step, and then open an issue or whatever tracking method to use the right approach as a follow-up?
