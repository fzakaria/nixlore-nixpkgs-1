From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `writeShellApplication` does not quote `runtimeEnv` strings, triggering SC2209
Date: Sun, 22 Dec 2024 11:48:11 +0000
Message-ID: <367288.c2558428082@nixpkgs.nixlore.dev>
In-Reply-To: <367288@nixpkgs.nixlore.dev>
References: <367288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367288#issuecomment-2558428082
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`toShellVar` uses `escapeShellArg` which used to always quote, but https://github.com/NixOS/nixpkgs/pull/333744 made it only quote when necessary.

I would lean towards just disabling that ShellCheck warning, but we could also have two separate `escapeShellArg`s: one for humans to look at and one for computers to look at.
