From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] open{jdk{8,11,17,21,23},jfx{17,21,23}}: deduplicate
Date: Fri, 08 Nov 2024 23:18:28 +0000
Message-ID: <350736.c2465889766@nixpkgs.nixlore.dev>
In-Reply-To: <350736@nixpkgs.nixlore.dev>
References: <350736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350736#issuecomment-2465889766
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this, but I don't see the advantage of rewriting the update script.

What's the painful part of running Java in the update script? The main reason for using Java was to avoid re-implementing the version parse logic. (https://github.com/NixOS/nixpkgs/pull/306616#discussion_r1615258096). Also, it looks like the Python version doesn't work as expected: https://nixpkgs-update-logs.nix-community.org/jdk23/2024-10-31.log
It updates the version to `refs/tags/jdk-23.0.1+11` (BTW, why not `jdk-23.0.1-ga`, I find the `-ga` suffix more user friendly. In my opinion, the build version number should only be used for non-GA versions)
