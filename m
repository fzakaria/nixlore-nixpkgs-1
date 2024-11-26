From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uwsm: prefer user env binaries at runtime
Date: Tue, 26 Nov 2024 08:05:14 +0000
Message-ID: <358883.c2499928387@nixpkgs.nixlore.dev>
In-Reply-To: <358883@nixpkgs.nixlore.dev>
References: <358883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358883#issuecomment-2499928387
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is something upstream would need to fix in either case.

I think the fact that `PATH` (or any other environment variable besides the global env) is passed to the is the worst offender here and fixing that would make our wrapping okay again.

I'd prefer a more explicit API here; something that would let us pass specific binaries or a lookup path at configure time would be better perhaps.
