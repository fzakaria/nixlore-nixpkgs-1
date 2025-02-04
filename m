From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: warn if clang's `--target` option is used on a wrapped compiler
Date: Tue, 04 Feb 2025 21:53:25 +0000
Message-ID: <323869.c2635158035@nixpkgs.nixlore.dev>
In-Reply-To: <323869@nixpkgs.nixlore.dev>
References: <323869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323869#issuecomment-2635158035
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My (brief) reading of the code is it only uses `--target` when it's being configured for cross-compiling - and cross-compiling with a compiler wrapped for another platform is one of those things that this warning was supposed to flag up as something that "only works by accident". The silly bit here is `wasm-opt-sys` taking _any_ warning as a failure.
