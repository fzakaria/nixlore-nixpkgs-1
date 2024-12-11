From: "peperunas" <peperunas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bug(wyoming-faster-whisper): ValueError: This CTranslate2 package was not compiled with CUDA support
Date: Wed, 11 Dec 2024 00:50:39 +0000
Message-ID: <363601.c2533367457@nixpkgs.nixlore.dev>
In-Reply-To: <363601@nixpkgs.nixlore.dev>
References: <363601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/363601#issuecomment-2533367457
X-GitHub-Login: peperunas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Worked by rebuilding ctranslate2 to use CUDA and CuDNN.

This issue can be closed.
On Dec 10, 2024 at 22:05 +0000, Giulio De Pasquale ***@***.***>, wrote:
> Hello Martin,
>
> Thanks for the heads-up! I always passed `cudaSupport` on a per-package basis because rebuilding my entire system was either very long or some package failed building. I will try now with the binary cache and update on the results.
>
> On Dec 9, 2024 at 17:14 +0000, Martin Weinelt ***@***.***>, wrote:
> > > ValueError: This CTranslate2 package was not compiled with CUDA support
> > Sorry, I completely misread the error message. The wyoming-faster-whisper module only configures faster-whisper and expects that you enable nixpkgs.config.cudaSupport in your config.
> > Make sure to set up the nix-community cache to get the unfree cuda packages not available on cache.nixos.org though.
> > https://discourse.nixos.org/t/cuda-cache-for-nix-community/56038
> > —
> > Reply to this email directly, view it on GitHub, or unsubscribe.
> > You are receiving this because you authored the thread.Message ID: ***@***.***>
