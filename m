From: "lukaswrz" <lukaswrz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/cli: add wrappingValueString option to `toGNUCommandLineShell`
Date: Tue, 06 May 2025 19:32:16 +0000
Message-ID: <373332.r2819403293@nixpkgs.nixlore.dev>
In-Reply-To: <373332@nixpkgs.nixlore.dev>
References: <373332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373332#pullrequestreview-2819403293
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I believe there’s some confusion here about how quoting works in Bash. `--foo=bar` does not need to be quoted because there are no characters in that string that Bash would not pass verbatim to the `exec*()` call. `escapeShellArgs` behaves as expected here. It also correctly escapes the string when it is actually required, for example:
```
nix-repl> lib.cli.toGNUCommandLineShell {optionValueSeparator = "=";} {foo = "bar baz";}
"'--foo=bar baz'"
```

Regarding this:

> a program only accepts command line arguments via the `=` syntax (something I've experienced)

This is correct from my experience as well, and it is true of many programs that use GNU's functions for argument parsing (e.g. GNU `getopt`/`getopt_long`/Argp). #404233 would solve this issue.

I’d recommend closing this PR as well as the linked issue.
