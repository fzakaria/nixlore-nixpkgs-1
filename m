From: "jackwilsdon" <jackwilsdon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beets: fix building
Date: Sun, 03 Dec 2023 16:33:07 +0000
Message-ID: <268598.c1837532382@nixpkgs.nixlore.dev>
In-Reply-To: <268598@nixpkgs.nixlore.dev>
References: <268598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268598#issuecomment-1837532382
X-GitHub-Login: jackwilsdon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we can just set `testPaths` to `[]` when a plugin is disabled, as plugins that actually have tests still need their tests listed in `testPaths` so we can exclude their tests when the plugin is disabled (that's all `testPaths` is used for).

I think the issue you're seeing would have actually happened before this PR too (the package would still be assuming sonosupdate has tests), except there wouldn't have been an easy workaround.

A better solution is definitely required here though.
