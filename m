From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.paddlepaddle: mark as `sourceProvenance` `binaryNativeCode`
Date: Sun, 12 Oct 2025 03:11:47 +0000
Message-ID: <296529.c3393875127@nixpkgs.nixlore.dev>
In-Reply-To: <296529@nixpkgs.nixlore.dev>
References: <296529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296529#issuecomment-3393875127
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bit me today. I've spent the past 9 hours troubleshooting a problem with open webui which turned out to be a problem with ollama which turned out to actually be a problem with safetensors which turned out to be a problem with paddlepaddle detecting whether avx2 is supported at build time and using avx2 instructions if so, except the nix package pulls from pypi which was clearly built on a system that had avx2 support. If this were built from source in nixpkgs, that check would have determined that avx2 is not supported on x86_64 linux and this whole saga could have been avoided.

Unless it, god forbid, turns out to be a problem with yet another pack... no I'm not tempting fate.
