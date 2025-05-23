From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python314: add zstd dependency
Date: Fri, 23 May 2025 14:37:08 +0000
Message-ID: <409307.c2904646223@nixpkgs.nixlore.dev>
In-Reply-To: <409307@nixpkgs.nixlore.dev>
References: <409307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409307#issuecomment-2904646223
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked into some upstream issues and found that zstd isn't being detected when it's not in the standard path. https://github.com/python/cpython/pull/133027/files#r2074223196
Currently, it appears that zstd support isn't working on upstream's aarch64-darwin builds. 
https://buildbot.python.org/#/builders/1772/builds/144

The fix is actually straightforward: we need to provide pkg-config on Darwin, just like we do for other platforms. Simply adding it would trigger a rebuild of Darwin's stdenv, so we should add pkg-config to nativeBuildInputs only for versions 3.14+. This allows libzstd to be properly detected and compiled.
