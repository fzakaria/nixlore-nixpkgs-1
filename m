From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Sun, 30 Jun 2024 22:48:25 +0000
Message-ID: <323056.c2198789056@nixpkgs.nixlore.dev>
In-Reply-To: <323056@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#issuecomment-2198789056
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the discourse post you mentioned that one now needs to do `${getBin cuda_nvcc}/bin/nvcc`. If you put the `bin` output first in the list however, `${cuda_nvcc}/bin/nvcc` will continue to work and you also get the `bin` output by default if you `nix-build`.

I also ran into this with ffmpeg and that's the fix. I put `out` last in the list because, in ffmpeg's case, it's entirely empty.
