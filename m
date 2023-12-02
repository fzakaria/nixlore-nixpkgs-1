From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] cudaPackages.setupCudaHook: propagate deps and the hook
Date: Sat, 02 Dec 2023 16:54:35 +0000
Message-ID: <271078.c1837201646@nixpkgs.nixlore.dev>
In-Reply-To: <271078@nixpkgs.nixlore.dev>
References: <271078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271078#issuecomment-1837201646
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The closure for `python3.withPackages (ps: with ps; [ torch torchaudio torchvision ])` is now 8G for the `cudaCapabilities = [ "8.6" ]` variant: https://gist.github.com/SomeoneSerge/4672d16693d03ae5808fa1e81b4544cc

One odd thing I observe is that `nvcc` is part of the closure, and that means that `setupCudaHook` is, and so is `gcc11` because the hook links it directly...

~~Also it seems like the `cxxdev` trick may not have worked as intended because if I add `torch.cxxdev` to that list I still get 8G?~~ The `cxxdev` hack did work because the `cxxdev` output isn't present in the gisted list

- NVCC is part of the closure because of `openai-triton`
- libcublas-static part of the closure because of opencv4, which is part of the closure because of ffmpeg, which is part of the closure because of torchaudio
