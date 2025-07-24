From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsPlain.<system>: init
Date: Thu, 24 Jul 2025 16:27:22 +0000
Message-ID: <423281.c3114101818@nixpkgs.nixlore.dev>
In-Reply-To: <423281@nixpkgs.nixlore.dev>
References: <423281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423281#issuecomment-3114101818
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a nice certainty about having a file that does exactly the right thing, but doing the memoization in the entrypoint does seem better in terms of keeping things simple for users.

Only downside is that we don't push users to invoke nixpkgs once, because they can get away with it until they use overlays or other parameters. Functions are notoriously not suitable for comparisons, in principle excluding them from being an argument to a memoized function.
