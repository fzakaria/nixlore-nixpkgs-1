From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/{assertions,warnings}: implement as tree-like attrs
Date: Tue, 17 Sep 2024 09:25:52 +0000
Message-ID: <342372.c2355016202@nixpkgs.nixlore.dev>
In-Reply-To: <342372@nixpkgs.nixlore.dev>
References: <342372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342372#issuecomment-2355016202
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't review right now, but I already have some (incomplete) thoughts:

- If you haven't already, please read / be aware of https://github.com/NixOS/nixpkgs/pull/97023
  It was reverted because triggering the checks at the right time is tricky. I don't think this PR changes that, which is good, but it may have other design aspects that could be interesting.
- Disabling whole trees of checks `mkIf`- or `enable`-style (or similar) will be good for laziness / performance and module DX
- We may consider not to translate existing checks into the new structure, but just trigger two independent check systems
- I've said checks to generalize assertions and warnings just now, but maybe we want to reserve that term for derivations that check things (for example, checks as in flakes, or `system.checks` in NixOS)
