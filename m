From: "mboyea" <mboyea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `writeShellApplication` does not quote `runtimeEnv` strings, triggering SC2209
Date: Sun, 22 Dec 2024 15:42:19 +0000
Message-ID: <367288.c2558497096@nixpkgs.nixlore.dev>
In-Reply-To: <367288@nixpkgs.nixlore.dev>
References: <367288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/367288#issuecomment-2558497096
X-GitHub-Login: mboyea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be wrong to disable SC2209 in `pkgs.writeShellApplication` by default.

I also think it would be wrong to expect the end user to disable SC2209 when they come across this build issue.

#333744 was justified as:

> This can help generate nicer-looking command lines.

My guess is that the correct solution is to revert changes to `lib.toShellVar` made by #333744. Then strip the quotations in the downstream function to generate nicer-looking command lines where it is a problem. The default should not be to leave the variable unquoted, because I believe even ascii characters like `ls` could expand depending upon the shell interpreter used (hence the existence of SC2209 is justified).
