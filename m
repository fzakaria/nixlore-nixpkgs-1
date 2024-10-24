From: "xokdvium" <xokdvium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] just: fix cross-compilation
Date: Thu, 24 Oct 2024 22:29:46 +0000
Message-ID: <351032.c2436451890@nixpkgs.nixlore.dev>
In-Reply-To: <351032@nixpkgs.nixlore.dev>
References: <351032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351032#issuecomment-2436451890
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An easier and more portable approach would probably be to just copy the documentation from buildPackages.just when cross compiling.

Thanks for the tip! I wasn't sure how to best handle it in this case. 
In fact the docs were building fine when retargeting cargo for the host system, but that seemed fragile to me. I implemented it how you suggested: 

For native compilation we buid the docs if `withDocs` is set, if we are cross-compiling then they get copied from `buildPackages.just`.

It's a bit more work to compile `just` natively than only the docs, but a more general solution is preferable in this case.
