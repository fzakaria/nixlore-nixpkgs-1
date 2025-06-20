From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vectorcode.chromadb: enable check phase
Date: Fri, 20 Jun 2025 17:16:54 +0000
Message-ID: <417811.c2992318720@nixpkgs.nixlore.dev>
In-Reply-To: <417811@nixpkgs.nixlore.dev>
References: <417811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417811#issuecomment-2992318720
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I get your argument, that the `aarch64-linux` package works when used in a normal runtime environment. But it seems problematic that _any_ package that tries to import chromadb will fail while in a build sandbox.
> 
> [`nixpkgs-review`](https://github.com/NixOS/nixpkgs/pull/412528#issuecomment-2953163606) built the 33 packages that import chromadb on aarch64-linux (sandbox==true).

Interesting. So those packages must each either not invoke whichever part of chromadb imports onnxruntime during their tests, or disable any tests that do on aarch64-linux.
