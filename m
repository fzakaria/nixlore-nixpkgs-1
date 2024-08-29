From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] installShellFiles: rework and add installBin function
Date: Thu, 29 Aug 2024 00:10:29 +0000
Message-ID: <332612.c2316464242@nixpkgs.nixlore.dev>
In-Reply-To: <332612@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612#issuecomment-2316464242
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philiptaron you commented about using `testEqualContent`. However, from what I have seen, it does test singular files, not directory trees. So I prefer to keep it as is.

-----------------------------------

@infinisil i want to ask your opinion about a specific decision.

As I have written in https://github.com/NixOS/nixpkgs/pull/332612/commits/f72e74d7aef142ea16d0841fa4322fc1310bb913:

> Rationale: Since RFCs 140 and 146, the old category-based hierarchy is
> deprecated and obsolete, and a new approach took place: packages should be as
> self-contained as possible.
> 
> This paradigm is reflected in many new strict checks that prohibit a package to
> refer to files outside its directory tree.
> 
> Following this spirit, this commit essentially moves nixpkgs
> pkgs/test/default.nix to ./tests/default.nix.

What do you think? Is this a good approach?
