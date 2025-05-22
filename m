From: "balsoft" <balsoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow customizing fetchurl hashedMirrors
Date: Thu, 22 May 2025 11:30:16 +0000
Message-ID: <409010.c2900879969@nixpkgs.nixlore.dev>
In-Reply-To: <409010@nixpkgs.nixlore.dev>
References: <409010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409010#issuecomment-2900879969
X-GitHub-Login: balsoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> hashedMirrors is a different kind of thing IMO; a customization point for that would make sense to me. For the rest, I’m not sure I see the value: you can’t avoid downloading external URLs even if you override all of these mirrors. I think the best solution there is to set up a selective caching HTTPS proxy, which is something Nix/Nixpkgs should support quite well at this point.

It's currently handled by the same mechanism, and adding an override specifically for it is _more work_ than adding an override for the entire mirror list, all for less functionality. If in the future we want to get rid of non-hashed mirrors entirely, this PR doesn't make it any more difficult to do.
