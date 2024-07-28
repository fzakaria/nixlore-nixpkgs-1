From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: 9.6.3-binary -> 9.6.4-binary
Date: Sun, 28 Jul 2024 02:42:19 +0000
Message-ID: <297418.c2254320615@nixpkgs.nixlore.dev>
In-Reply-To: <297418@nixpkgs.nixlore.dev>
References: <297418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297418#issuecomment-2254320615
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We run into a different issue with GHC 9.6.4. I'm pretty confident it's hsc2hs's fault. When building the clock package, hsc2hs passes `-no_fixup_chains` to `ld` which isn't present on darwin.

ld64 was upgraded to 951.9 in https://github.com/NixOS/nixpkgs/pull/307880, which is the version shipped with Xcode 15. The `-no_fixup_chains` flag should be supported now. The bindist and bootstrap issue should also be fixed in ~~https://github.com/NixOS/nixpkgs/pull/330559~~ https://github.com/NixOS/nixpkgs/pull/330560.
