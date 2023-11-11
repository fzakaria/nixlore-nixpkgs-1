From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/check-by-name: print failed command output
Date: Sat, 11 Nov 2023 12:16:44 +0000
Message-ID: <261693.c1806801341@nixpkgs.nixlore.dev>
In-Reply-To: <261693@nixpkgs.nixlore.dev>
References: <261693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261693#issuecomment-1806801341
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin where is the "escape hatch" from these tests, like you asked for in https://github.com/NixOS/nixpkgs/pull/263082#issuecomment-1776685453 (and I added in https://github.com/NixOS/nixpkgs/pull/263082/commits/bde78f5990697c766847c0d117b397f436ebb0e8)

I'm very disturbed by the fact that, contrary to discussion, these checks have been designed so that if there is a bug in the tests you can't fix the test within the same PR that it's obstructing.  You have to file a separate PR to fix the test and **then wait for Hydra to advance the channel** before you can resume work on the obstructed PR.  The by-name checks are even foolishly using `include_str!("eval.nix")` to further ossify the whole mess.

This is absurd.

This is precisely the problem with ofborg being out-of-tree, and we're making it worse.

This is not what was agreed to.

Right now the only way to fix broken tests is to simply disable the github action.  As it stands that is precisely what I will do if I have a PR that gets blocked by malfunctioning tests.
