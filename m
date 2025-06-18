From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vllm: cannot serve models using CUDA + NVIDIA 5090
Date: Wed, 18 Jun 2025 21:41:47 +0000
Message-ID: <406675.c2985774111@nixpkgs.nixlore.dev>
In-Reply-To: <406675@nixpkgs.nixlore.dev>
References: <406675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406675#issuecomment-2985774111
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Same issue with a 5080, I'm trying to build the latest python312Packages.vllm but it eats my entire 64gb of ram 10 minutes into to build and then freezes my entire machine.

I forgot to put it in my command, but `--cores 2` is a pretty safe way to avoid the memory problems + enabling zram. In my WSL environment I made the swap 64GB to deal with it, but really just setting `--cores [1-6]` is a safe bet in my experience.

The build is still running for me. Unclear how much longer it needs to go. Seems to be building CUDA itself right now.
