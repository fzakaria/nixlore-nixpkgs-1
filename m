From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] code-cursor: use generic vscode package builder
Date: Fri, 06 Jun 2025 16:36:17 +0000
Message-ID: <413785.r2905436678@nixpkgs.nixlore.dev>
In-Reply-To: <413785@nixpkgs.nixlore.dev>
References: <413785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413785#pullrequestreview-2905436678
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Doesn't build on Darwin. You need to make it work there also.

This is a very cool *and* a very risky patch:
1. Cursor checksums its own code and runs an integrity check
2. Darwin packages are code-signed and won't launch without it. (This is why we left the app alone and only added a bin wrapper in  its own directory.)
3. With a change this radical, you should come on board as a maintainer.

P.S. You will also need an active presence on the Cursor forum to respond to nix bugs there. There's a big risk that the base version of vscode you're using and the base version Cursor's is using diverge. It's not an issue for windsock as they use a maintained integration API in vscode while code-cursor modifies vscode itself.
