From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magma: unbreak for cudaPackages_12
Date: Thu, 25 Jan 2024 13:38:42 +0000
Message-ID: <283640.c1910239856@nixpkgs.nixlore.dev>
In-Reply-To: <283640@nixpkgs.nixlore.dev>
References: <283640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283640#issuecomment-1910239856
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ConnorBaker AFAIK the effective linear algebra backend is mediated with the [`torch.backends.cuda.preferred_linalg_library`](https://pytorch.org/docs/stable/backends.html#torch.backends.cuda.preferred_linalg_library) function in pytorch. Options are "cusolver" and "magma", with the default being a heuristic choice made by PyTorch. So it's possible that if cuSOLVER is available in your environment that magma may not be used at all.

Also, IIUC, magma/cuSOLVER are only utilized for PyTorch functions related to matrix inversion, QR/Cholesky/LU decomposition, and SVD. A ViT training loop will not include any of these AFAIK.

tldr, I'm a big fan of running benchmarks but I'm concerned that we may not have benchmarked quite the right thing in this case
