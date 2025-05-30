From: "numinit" <numinit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: configurable blocksize
Date: Fri, 30 May 2025 05:41:12 +0000
Message-ID: <411966.r2880230679@nixpkgs.nixlore.dev>
In-Reply-To: <411966@nixpkgs.nixlore.dev>
References: <411966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411966#pullrequestreview-2880230679
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

As discussed, it would be good to `assert lib.warnIf` toward the start of this file with an eval warning. Make the message something like:

```
You are changing the Postgres block size from its default! Note that this will break disk compatibility with existing databases, and will disable the regression test suite.

If this breaks, do not report a bug in nixpkgs.
```

Or add some other suitable creatively dire things.
