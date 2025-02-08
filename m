From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.boxx: fix build, remove outdated dependency
Date: Sat, 08 Feb 2025 19:11:44 +0000
Message-ID: <380403.c2645907753@nixpkgs.nixlore.dev>
In-Reply-To: <380403@nixpkgs.nixlore.dev>
References: <380403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380403#issuecomment-2645907753
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While testing and debugging this PR, I stumbled on this upstream issue: https://github.com/DIYer22/bpycv/issues/51.

It turns out that `bpycv` doesn't support `blender` versions 4 and up (and in fact our tests for `bpycv` were probably silently failing for quite a while because without the `--python-exit-code` flag blender didn't propagate error codes from the test script).

Nixpkgs currently ships `blender` 4.3.2 and both the upstream author of `bpycv` and our nixpkgs maintainer don't seem too interested in maintaining it. So, unfortunately, maintaining `bpycv`, `boxx`, `zcs` and `fn` in nixpkgs doesn't seem to be currently worth it, so I am going to push for the removal of these packages.
