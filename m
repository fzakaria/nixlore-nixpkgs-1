From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] anki: 24.06.2 -> 24.06.3, rust 1.80 fix
Date: Sun, 11 Aug 2024 07:35:19 +0000
Message-ID: <333602.c2282656863@nixpkgs.nixlore.dev>
In-Reply-To: <333602@nixpkgs.nixlore.dev>
References: <333602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333602#issuecomment-2282656863
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@emilazy would you happen to you know or be able to check what filesystem the community builder uses for /tmp (or whatever directory the build happens in)?

In particular I'm curious about the file timestamp granularity, some filesystems have a one second granularity and that'd lead to these kinds of failures.
Something like `for _ in 1 2; do touch /tmp/test; stat /tmp/test; done; rm /tmp/test` would do.
