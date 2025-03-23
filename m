From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: inherit lua & node packages before overrides
Date: Sun, 23 Mar 2025 18:22:38 +0000
Message-ID: <390702.c2746352495@nixpkgs.nixlore.dev>
In-Reply-To: <390702@nixpkgs.nixlore.dev>
References: <390702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390702#issuecomment-2746352495
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per my original description, those notes were mainly intended to aid the PR review and highlight overrides that should probably be removed at some point.

I think it's fine for `extra.nix` to focus on introducing/inheriting packages while `overrides.nix` contains any bespoke overrides, regardless of where the base package comes from.

IMO once we've figured out which overrides are needed, the ones that aren't needed can be dropped and the others can have the comment removed. At that point it shouldn't matter where the base package came from.

---

I'm starting to suspect that most of the overrides shouldn't be necessary, and the reason not having the `dependencies` attribute broke nixvim is due to its `combinePlugins` option not correctly handling propagated inputs.

None of us in nixvim are _too_ familiar with `buildNeovimPlugin` and our `combinePlugins` option was written by a third party contributor, so it's been a struggle to pinpoint the issue. 😅
