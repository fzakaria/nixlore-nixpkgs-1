From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtensorflow: 2.13.0 -> 2.14.0
Date: Mon, 04 Nov 2024 08:02:27 +0000
Message-ID: <272838.c2454039167@nixpkgs.nixlore.dev>
In-Reply-To: <272838@nixpkgs.nixlore.dev>
References: <272838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272838#issuecomment-2454039167
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the update !
> 
> > Would you be able to compute the deps hash for CUDA-enabled `aarch64-linux`?
> 
> ```
> nix-build --arg config '{ allowUnfree = true; cudaSupport = true; }' --system aarch64-linux -A python311Packages.tensorflow
> ```

Thanks, learned something new. I "enabled" `cudaSupport` by building `tensorflowWithCuda` before, which did not trigger this. Should be fixed now.
