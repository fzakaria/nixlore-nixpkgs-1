From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgs/top-level: make package sets composable (reapply)
Date: Wed, 05 Feb 2025 13:51:52 +0000
Message-ID: <376988.c2636911712@nixpkgs.nixlore.dev>
In-Reply-To: <376988@nixpkgs.nixlore.dev>
References: <376988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376988#issuecomment-2636911712
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have prepared a revert to limit the disruption
- #379615

As said, that's not a value judgement; just balancing the interests of users.
I think some of the ideas here are valid, and can be implemented with minimal disruption.

To summarize our findings and requirements so far:
- current implementation of the change is too disruptive
- breaking changes should come with release notes
- breaking changes in core components should be handled with deprecation warnings
- `nixpkgs.hostPlatform = "x86_64-linux";` should be accepted
- `nixpkgs.hostPlatform = lib.elaborate "x86_64-linux";` should be accepted with a deprecation warning
- `config.nixpkgs.hostPlatform` (the option value, not the definitions) should be in a canonical form, as much as possible
- either `lib.elaborate` should be idempotent, or we could use a similar function that canonicalizes a platform in a better way

These are competing requirements, but not mutually exclusive.
Doing this correctly, respecting users, will take a bit of effort, hence the [revert](https://github.com/NixOS/nixpkgs/pull/379615).
