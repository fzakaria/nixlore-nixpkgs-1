From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `writeShellApplication` does not quote `runtimeEnv` strings, triggering SC2209
Date: Sun, 22 Dec 2024 20:29:14 +0000
Message-ID: <367288.c2558588088@nixpkgs.nixlore.dev>
In-Reply-To: <367288@nixpkgs.nixlore.dev>
References: <367288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367288#issuecomment-2558588088
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My personal recommendation is to disable SC2209 for the line that sets all of the environment variables.  My reasoning is that I think it's unlikely that someone writes `runtimeEnv.FOO = "ls";` is expecting `ls` to be run as a command, so I think the ShellCheck warning is less relevant there.

The protection afforded by SC2209 is intended for the use case where the user writes `FOO=ls` in a Bash script, where it's more likely that the user might have typo'd a command interpolation and meant to write `FOO="$(ls)"`, but that's not exactly what is happening here, I think.
