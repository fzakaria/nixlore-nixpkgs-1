From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rocm-runtime is still using gcc, is about to become broken by gcc13
Date: Sun, 03 Dec 2023 23:18:11 +0000
Message-ID: <271943.c1837633935@nixpkgs.nixlore.dev>
In-Reply-To: <271943@nixpkgs.nixlore.dev>
References: <271943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271943#issuecomment-1837633935
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>you guys think you're using only clang, but in fact you're not.

Unfortunately, I'm aware. I was working on making ``rocmPackages`` use only libc/libcxx/etc, but it's rather WIP.

>I tried to do this, but it's far from clear where this needs to be done.

It's likely all the way to the root - ROCm LLVM. It has a GCC backend which is used.

Any chance you could give me the error log for ``rocm-runtime`` so I don't have to rebuild ROCm LLVM and a bunch of other stuff?
