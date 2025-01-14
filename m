From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 14 Jan 2025 01:53:52 +0000
Message-ID: <367229.c2588602758@nixpkgs.nixlore.dev>
In-Reply-To: <367229@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#issuecomment-2588602758
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The latest commit (d458fc237cfc4da70f2dad7e291199d88c1b202f) sometimes fails to build for me. It passes on the second run. The history test is also known to be flaky in https://github.com/fish-shell/fish-shell/issues/8789. Maybe we could disable it?

(`nix build --rebuild` can be used to test rebuild even with path existing.)

`fish> pexpects/history.py..FAILED (5207 ms)`
```
fish> 184/187 Test #168: history.py ...............................***Failed    5.27 sec
fish> pexpects/history.py..FAILED (5207 ms)
fish> Failed to match pattern: prompt 16
fish> history.py:101: timeout from expect_prompt("history delete -e -C 'echo hello'" + TO_END_SUFFIX)
fish> Escaped buffer:
fish> When written to the tty, this looks like:
fish> <-------
fish> (no trailing newline)------->
fish> Last 10 messages:
fish> OUTPUT      29.83 ms (Line 87): echo hello\r\n
fish> OUTPUT      +0.45 ms (Line 87): prompt 13>
fish>  INPUT      +0.28 ms (Line 91): history search --exact 'echo hell' | cat\n
fish> OUTPUT      +0.62 ms (Line 92): history search --exact 'echo hell'
fish> OUTPUT      +2.08 ms (Line 92): prompt 14>
fish>  INPUT      +0.25 ms (Line 95): history search --prefix 'echo start*echo end' | cat\n
fish> OUTPUT      +2.29 ms (Line 96): echo start1; builtin history; echo end1\r\n
fish> OUTPUT      +0.48 ms (Line 96): prompt 15>
fish>  INPUT      +0.20 ms (Line 100): history delete -e -C 'echo hello'\n
fish> OUTPUT      +1.40 ms (Line 101): history delete -e -C 'echo hello'\rprompt 15>history delete -e -C 'echo hello'\x1b]133;C\x07\x1b[?2004l\x1b[>4;0m\x1b>\x1b]133;D;0\x07\x1b[?25h⏎                                                                              \r⏎ \r\rprompt 16>\x1b[?2004h\x1b[>4;1m\x1b=
fish> Tmpdir is /build/fishtest-69ukorqn
fish> Failed tests:
fish>     pexpects/history.py
fish> 185/187 Test #178: signals.py ...............................   Passed    4.72 sec
fish> 186/187 Test #154: bind_mode_events.py ......................   Passed   40.29 sec
fish> 187/187 Test #187: cargo-test ...............................   Passed   50.95 sec
fish> 99% tests passed, 1 tests failed out of 187
fish> Total Test time (real) =  55.27 sec
fish> The following tests did not run:
fish>    63 - git.fish (Skipped)
fish>    92 - print-help.fish (Skipped)
fish>   125 - tmux-abbr.fish (Skipped)
fish>   126 - tmux-autosuggestion.fish (Skipped)
fish>   127 - tmux-bind.fish (Skipped)
fish>   128 - tmux-bind2.fish (Skipped)
fish>   129 - tmux-commandline.fish (Skipped)
fish>   130 - tmux-complete.fish (Skipped)
fish>   131 - tmux-complete2.fish (Skipped)
fish>   132 - tmux-history-search.fish (Skipped)
fish>   133 - tmux-job.fish (Skipped)
fish>   134 - tmux-multiline-prompt.fish (Skipped)
fish>   135 - tmux-prompt.fish (Skipped)
fish>   136 - tmux-scrollback.fish (Skipped)
fish>   137 - tmux-signal.fish (Skipped)
fish>   138 - tmux-transient.fish (Skipped)
fish> The following tests FAILED:
fish>   168 - history.py (Failed)
fish> Errors while running CTest
fish> FAILED: CMakeFiles/fish_run_tests /build/source/build/CMakeFiles/fish_run_tests
fish> cd /build/source/build && env CTEST_PARALLEL_LEVEL=14 FISH_FORCE_COLOR=1 FISH_SOURCE_DIR=/build/source /nix/store/38cffsqqx823crf1i4bcf6zz1qz1hgpd-cmake-3.30.5/bin/ctest --force-new-ctest-process --output-on-failure --progress
fish> ninja: build stopped: subcommand failed.
```
Another thing I noticed is that, the default output `out` also contains `man`, `pkgconfig`, which can be split into `man` and `dev` outputs. But the benefit is quite small, because they are only <5% of the total size. They are previously packaged as is, so I don't have strong opinion about it.
