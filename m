From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci/eval: make eval for non-native platforms less incorrect
Date: Fri, 14 Feb 2025 16:37:43 +0000
Message-ID: <378922.c2659791313@nixpkgs.nixlore.dev>
In-Reply-To: <378922@nixpkgs.nixlore.dev>
References: <378922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378922#issuecomment-2659791313
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, thanks. So the `builtins.currentSystem` part happens in the `top-level/release-...` code. From what you wrote in the PR description, I understood this to be somewhere in the expressions for chromedriver, electron etc. - but couldn't find it at all there.

This whole thing seems to be equivalent to "Should we run eval for the different platforms on *those* platforms directly?". Like, right now we run all of the 4 eval jobs on x86_64-linux. We could run them on the other 3 available GitHub runners, though - aarch64-linux, and both as -darwin as well. Would we expect eval to be any worse in that case? Surely not. Clearly, we could only benefit from having `builtins.currentSystem` have the right value.

If we can achieve the same with this setting and we don't need to switch to other runners (which not be available in the same number as the x86_64 runners) - even better.

So I don't see any reason why we should *not* to this.
