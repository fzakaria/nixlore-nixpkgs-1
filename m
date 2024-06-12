From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rustc on staging
Date: Wed, 12 Jun 2024 00:32:12 +0000
Message-ID: <318674.c2161844900@nixpkgs.nixlore.dev>
In-Reply-To: <318674@nixpkgs.nixlore.dev>
References: <318674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318674#issuecomment-2161844900
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `hardeningDisable =["zerocallusedregs"]` leads to a different error:
```
  cargo:warning=clang: warning: argument unused during compilation: '-mmacos-version-min=10.12' [-Wunused-command-line-argument]
  cargo:warning=clang: error: unsupported option '-arch' for target 'wasm32-unknown-unknown'
```
Is it possible to set `CC_wasm32_unknown_unknown` to a clang with the right flags? I tried setting it to clang-unwrapped, but that didn’t work due to not finding libc headers.
