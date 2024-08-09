From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/attrsets: add `filterAttrsRecursiveCond`
Date: Fri, 09 Aug 2024 02:08:36 +0000
Message-ID: <333323.c2277015561@nixpkgs.nixlore.dev>
In-Reply-To: <333323@nixpkgs.nixlore.dev>
References: <333323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333323#issuecomment-2277015561
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. Not sure why building the tests locally didn't catch this, I guess I ran the wrong command 🫤 EDIT: I built `lib/tests/misc.nix` instead of `lib/tests/release.nix`.

Unlike `mapAttrsRecursive`, which maps leaf nodes only, the filter predicate is being applied to branch nodes as well.

This breaks a fundamental assumption of this PR, so I'll mark it as a draft for now.

EDIT: I've updated the description with some ideas around this.
