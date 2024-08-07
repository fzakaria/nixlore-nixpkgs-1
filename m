From: "TheRealKeto" <TheRealKeto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: castero
Date: Wed, 07 Aug 2024 17:27:17 +0000
Message-ID: <333019.c2273969625@nixpkgs.nixlore.dev>
In-Reply-To: <333019@nixpkgs.nixlore.dev>
References: <333019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333019#issuecomment-2273969625
X-GitHub-Login: TheRealKeto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like some tests have began to fail.

When testing, the traceback shows the following tests fail because they don't initialize the `curses` module correctly (with [`curses.initscr()`](https://docs.python.org/3/howto/curses.html#starting-and-ending-a-curses-application)).

- `test_display_get_input_str`
- `test_display_get_y_n`

These tests don't undermine the functionality of `castero` when building from source, so I'm inclined to believe that the culprit is `pytest` itself.

Looking further, `pytest` throws various deprecation warnings when the tests run.  I fear that the more NixOS receives updates to `pytest`, the more the tests will become more deprecated. It's unclear how NixOS feels about packages and their tests (particularly whether it's necessary for a maintainer to maintain package tests), but the current workaround is to disable these tests.

Adding the tests to the `disabledTests` field produces the result package, and `castero` continues to work as normal. I'd like some input on how to approach as this does feel pretty hacky.
