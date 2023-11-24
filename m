From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libgbm should be impure
Date: Fri, 24 Nov 2023 12:25:49 +0000
Message-ID: <269419.c1825605004@nixpkgs.nixlore.dev>
In-Reply-To: <269419@nixpkgs.nixlore.dev>
References: <269419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269419#issuecomment-1825605004
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> CUDA in general might need to be considered a driver and therefore impure

Yes, `libcuda.so` is a driver, and it normally expects a hard-coded version of the kernel module, which is why nixpkgs has been linking it impurely. The `cuda_compat` package (available only for jetsons and for the datacenter gpus) comes as part of the cuda toolkit (rather than part of `nvidia_x11`) and ships a `libcuda.so` compatible with the older cudatoolkit releases and the newer kernel modules (opposed to being compatible with the single revision). This is why it's tempting to try linking it directly when we can

Ultimately, I think we'll have to just test it ourselves and find out the limits
