From: "pjungkamp" <pjungkamp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `man-db` build system can't find `col` program
Date: Mon, 28 Oct 2024 09:45:47 +0000
Message-ID: <351845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/351845
X-GitHub-Login: pjungkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

According to [`man man`] piping the output of `man` to a file (not a tty) is supposed to strip the formatting (ANSI escape sequences) from the output text if the `MAN_KEEP_FORMATTING` environment variable is undefined. This however doesn't work on NixOS, formatting characters will never be stripped.

[`man man`]: https://gitlab.com/man-db/man-db/-/blob/main/man/man1/man.man1#L1216-1225

### Steps To Reproduce

Running `man man | cat` yields ANSI colored output.

### Expected behavior

Running `man man | cat` should not contain ANSI escape sequences.

### Additional context

The issue is the check for `PROG_COL` in the [`make_display_command`], but in our `man-db` derivation `PROG_COL` is always empty.
This is caused by [`MAN_CHECK_PROGS`] in [`configure.ac`] not finding `col` in `PATH` during the `configurePhase`.

This can be fixed by adding `--with-col=${util-linux}/bin/col` to out `configureFlags`, but the definition of `MAN_CHECK_PROGS` makes me wonder if we are picking up other programs from `buildPackages` in our derivation's output on cross-compilation....

[`make_display_command`]: https://gitlab.com/man-db/man-db/-/blob/main/src/man.c#L1650-1659
[`configure.ac`]: https://gitlab.com/man-db/man-db/-/blob/main/configure.ac#L296-297
[`MAN_CHECK_PROGS`]: https://gitlab.com/man-db/man-db/-/blob/main/m4/man-check-progs.m4#L2

---
GitHub: https://github.com/NixOS/nixpkgs/issues/351845
