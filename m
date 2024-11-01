From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnatPackages: AdaCore 2025 updates
Date: Fri, 01 Nov 2024 15:25:04 +0000
Message-ID: <352856.c2452065775@nixpkgs.nixlore.dev>
In-Reply-To: <352856@nixpkgs.nixlore.dev>
References: <352856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352856#issuecomment-2452065775
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- ~~`gnat12Packages`: only basic packages work since `gnatcoll-core` is broken due to https://github.com/AdaCore/gnatcoll-core/issues/88. The default gnat version has been bumped to 13 as a result.~~ Fixed.
- `gnat13Packages` works except for `gpr2` due to https://github.com/AdaCore/gpr/issues/11. `gpr2` isn't important in that package set (since `gnatprove` doesn't depend on it, so this is probably okay).
- `gnat14Packages` has no issues.

All in all, maybe a bit risky for 24.11. I've split out the gnat default update to https://github.com/NixOS/nixpkgs/pull/352894, since it's probably nice to match gcc.
