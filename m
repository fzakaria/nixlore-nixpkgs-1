From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openobserve: 0.7.2 -> 0.8.1
Date: Sun, 18 Feb 2024 12:58:20 +0000
Message-ID: <289522.c1951318729@nixpkgs.nixlore.dev>
In-Reply-To: <289522@nixpkgs.nixlore.dev>
References: <289522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289522#issuecomment-1951318729
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think so, I don't think it's clever enough to detect this situation (though I thought they were going to fix that 😕)

All unintentional `pkgs/by-name` false positives have been fixed by now. The failure is here because all packages defined via `pkgs/by-name` must use the standard `callPackage`, that's always been the case.

I fully admit that the error messages aren't great for this case, and they should be more actionable, and also indicate whether merging would break master. I'll work on this next week, see https://github.com/NixOS/nixpkgs-check-by-name/issues/6 for more updates.

I'll open a new PR to do this update that won't cause problems in a bit.

Edit: https://github.com/NixOS/nixpkgs/pull/289751
