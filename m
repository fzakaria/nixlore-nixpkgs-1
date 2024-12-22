From: "mboyea" <mboyea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `writeShellApplication` does not quote `runtimeEnv` strings, triggering SC2209
Date: Sun, 22 Dec 2024 15:50:13 +0000
Message-ID: <367288.c2558499268@nixpkgs.nixlore.dev>
In-Reply-To: <367288@nixpkgs.nixlore.dev>
References: <367288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367288#issuecomment-2558499268
X-GitHub-Login: mboyea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon reviewing [shellcheck.net/wiki/SC2209](https://www.shellcheck.net/wiki/SC2209), I have discovered that there is no risk of a shell interpreting `ls` as a command in `TEST_VAR=ls`.

However, I still lean away from disabling SC2209. Nix build-utils should not be opinionated on which ShellCheck warnings to enforce.
