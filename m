From: "lucasbergman" <lucasbergman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] moneydance: init at 2023.3_5064
Date: Mon, 29 Jan 2024 19:33:03 +0000
Message-ID: <283860.c1915420585@nixpkgs.nixlore.dev>
In-Reply-To: <283860@nixpkgs.nixlore.dev>
References: <283860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283860#issuecomment-1915420585
X-GitHub-Login: lucasbergman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lucasbergman I think it's fine to add it now.

:+1:

> I would make the same suggestion about using something like `lib.concatMapStringSep " " (flag: "--add-flags ${lib.escapeShellArg arg}") jvmFlags;`.

Okay, you and I have circled around this a long time. Forgive me, but I think I've got a way of doing this that is decently explicit and readable but not too cute. I've verified experimentally that this works even if your list of flags contains values with spaces or cursed characters like `'`. Rationale:

1. IMO `--add-flags` is meant to loop over many flags and dump them on the command line; that's why its name is plural. 
2. There's no way to avoid double-escaping, and I _think_ this is simplest way to encode that in one spot.

This is a Nix string literal with a shell script that calls a shell script? function? to generate another shell script. It's a miracle that it's not even crazier.

So, what do you think? :rofl:

> I would also rename the commit to `moneydance: add 'jvmFlags'`.

Love it. Done.
