From: "madsmtm" <madsmtm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix Flutter's reference to the `arch` binary on macOS
Date: Fri, 15 Mar 2024 12:49:50 +0000
Message-ID: <295650.c1999598891@nixpkgs.nixlore.dev>
In-Reply-To: <295650@nixpkgs.nixlore.dev>
References: <295650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295650#issuecomment-1999598891
X-GitHub-Login: madsmtm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, how can this work? `stdenv.hostPlatform.darwinArch` is just a string that evaluates to either `"x86_64"` or `"arm64"`, i.e. the result of `$(/usr/bin/arch)`, not the binary itself.

Yeah, you're completely correct, I overlooked that the other places where this is used, the replaced command is `` `/usr/bin/arch` ``, with the backticks, which makes the shell it's executed in execute the command and replace with the result.

I'm not sure what the best way to fix this is then? Is there some other place where Nix provides an `arch` binary? How much does it matter that Flutter is using the system path for that binary, and would a better approach be to change this to refer to just `arch` taken from the current PATH instead?
