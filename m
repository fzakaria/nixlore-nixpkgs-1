From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add randomHash helper
Date: Sun, 08 Dec 2024 13:05:44 +0000
Message-ID: <362599.c2525829109@nixpkgs.nixlore.dev>
In-Reply-To: <362599@nixpkgs.nixlore.dev>
References: <362599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362599#issuecomment-2525829109
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The use case makes sense, but I feel a bit uneasy about having such an impure function in `lib`, it definitely doesn't work with Flakes, and it also only works on Linux. It also depends on Nix internally not caching file contents to work. So if it all, the name should indicate that, something like `lib.unsafeLinuxRandomHash`, and the docs should also have big warning signs about it.

A better solution would be to implement this in Nix, e.g. by having it treat all-zero hashes specially, so if you could file an issue tracker in the Nix repo that would be great. Otherwise I think I'm generally fine with having this, I can't imagine a better workaround.
