From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-option: rewrite as a nix script
Date: Mon, 27 May 2024 21:22:22 +0000
Message-ID: <313497.r2081475268@nixpkgs.nixlore.dev>
In-Reply-To: <313497@nixpkgs.nixlore.dev>
References: <313497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313497#pullrequestreview-2081475268
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really like this rewrite, and would love to see it in nixpkgs.

There are some slight regressions compared to the existing implementation:
 - the old implementation supported a couple more flags (notably `--help`), though these were apparently entirely undocumented
 - the old version had a marginally nicer error message for nonexisting option paths; the new version currently just throws a (Nix) error (see below)

Additionally, I think it'd be nice to update the man page as well — it contains some example output which has changed slightly, and the `--show-trace` option is not mentioned there.
