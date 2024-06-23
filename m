From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: fix building with llvm
Date: Sun, 23 Jun 2024 02:51:14 +0000
Message-ID: <320432.c2184404157@nixpkgs.nixlore.dev>
In-Reply-To: <320432@nixpkgs.nixlore.dev>
References: <320432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2184404157
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @paparodeo
> 
> https://github.com/NixOS/nixpkgs/blob/b966a22b42e71914c65d9a2c0635e2d0f7d7a106/pkgs/development/compilers/rust/rustc.nix#L61
> 🤔

so that's adding to `NIX_LDFLAGS` which i believe gets picked up by the link wrapper so  https://github.com/NixOS/nixpkgs/pull/320432#issuecomment-2184188194 doesn't apply, as i think it is clang which is doing the translation and not ld. anyway, i guess you just need to check for useLLVM and then add `-lc++`. 

[edit]  or `stdenv.cc.libcxx` perhaps.
