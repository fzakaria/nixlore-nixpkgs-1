From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 17:35:02 +0000
Message-ID: <417811.c2992354541@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2992354541
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > [`nixpkgs-review`](https://github.com/NixOS/nixpkgs/pull/412528#issuecomment-2953163606) built the 33 packages that import chromadb on aarch64-linux (sandbox==true).
> 
> Interesting. So those packages must each either not invoke whichever part of chromadb imports onnxruntime during their tests, or disable any tests that do on aarch64-linux.

As far as I can tell, this is happening only when 1) `onnxruntime` is called to detect the environment 2) and when sandboxed. By the time a package imports `chromadb`, stage 1 has passed -- it's getting the binary from the build cache (or, if rebuilding from source, disabling the imports check handles this case).

It was tempting to simply mark this as broken on aarch64-linux, but then I try to put myself in the user's shoes and go the extra mile to make it work (just as you did with tests ;) ).
