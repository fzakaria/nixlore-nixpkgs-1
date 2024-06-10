From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 10 Jun 2024 01:41:29 +0000
Message-ID: <317772.r2106484194@nixpkgs.nixlore.dev>
In-Reply-To: <317772@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#pullrequestreview-2106484194
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> our flake outputs _definitely_ should not be stable API

`legacyPackages`, `lib` and `nixosModules` definitely need to be considered stable, but yeah not so much the others. (Side note: I think flakes has contributed to poorer understanding of stable interface surface for Nix code)

> We can let the backport PR be made and do any checks with CI and whatnot to ensure it is capable of handling this change and then merge.

I'm not worried about CI, that won't be a problem for it. I'm worried about people doing something like `nix build github:NixOS/nixpkgs/nixos-24.05#htmlDocs.nixpkgsManual`, which would break if https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1632475729 was backported. Even if we don't hear from anybody depending on this, and even if there's nobody at all depending on this, I think this is a great opportunity to preach interface stability.

My general thoughts: If an interface isn't explicitly marked as internal, we should assume it's public by default and therefore should be kept stable.

---

But, having written this, I also found a way to not break stability :)
