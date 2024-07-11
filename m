From: "pacien" <pacien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: visidata
Date: Thu, 11 Jul 2024 01:34:04 +0000
Message-ID: <326083.c2221820850@nixpkgs.nixlore.dev>
In-Reply-To: <326083@nixpkgs.nixlore.dev>
References: <326083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326083#issuecomment-2221820850
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> And I could have sworn visidata was working for me last week or
> so, before I ran `nix flake update` since then...although maybe
> I'm mistaken...

Thinking about it, `python3` in nixpkgs has switched from `python311` to
`python312` last month.

I managed to reproduce the issue locally as well,
confirming that something changed between those versions of Python.

This failure seems to be happening only with Python 3.12.4.
The test suite passes fine with Python 3.11.9 however.

The failing tests are:
- describe-error
- describe
- edit-type

All failing the same way with the number rounding.

> Do you, by any chance have `options.disp_float_fmt` set to anything?

The tests are executed in a sandboxed environment with Nix,
so user config should not affect those.
