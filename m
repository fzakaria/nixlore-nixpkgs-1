From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `writeShellApplication` does not quote `runtimeEnv` strings, triggering SC2209
Date: Tue, 24 Dec 2024 20:45:45 +0000
Message-ID: <367288.c2561415985@nixpkgs.nixlore.dev>
In-Reply-To: <367288@nixpkgs.nixlore.dev>
References: <367288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367288#issuecomment-2561415985
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would lean towards just disabling that ShellCheck warning, but we could also have two separate `escapeShellArg`s: one for humans to look at and one for computers to look at.

I'd very much be for a few new `libs.strings` functions. We really need separate ones for Fish anyways, because its quoting rules are different from POSIX shell. The old behavior could become `libs.strings.quoteShellArg{,s}`.
