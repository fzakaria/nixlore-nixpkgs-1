From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Kernel updates 2024-05-27 (incl 6.10-rc1)
Date: Tue, 28 May 2024 17:48:34 +0000
Message-ID: <315121.c2135805876@nixpkgs.nixlore.dev>
In-Reply-To: <315121@nixpkgs.nixlore.dev>
References: <315121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315121#issuecomment-2135805876
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@blitz @Ma27 @yu-re-ka I've just noticed that this has sadly regressed Rust on aarch64.  It now uses the aarch64-unknown-none target instead of the default one.  We could just build support for that into our default rustc, except that the build fails because it can't generate documentation for std for that target (because there is no std).  I think the only good way to resolve this is going to be for Rust's build system to be fixed to skip trying to generate std documentation only for no_std targets, or to at least provide that option.  I don't think I'm going to be able to work on that for at least a while.
