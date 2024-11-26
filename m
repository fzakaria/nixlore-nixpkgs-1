From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ant: use upstream launcher script
Date: Tue, 26 Nov 2024 23:54:29 +0000
Message-ID: <359451.c2502207830@nixpkgs.nixlore.dev>
In-Reply-To: <359451@nixpkgs.nixlore.dev>
References: <359451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359451#issuecomment-2502207830
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if using `substituteInPlace` is a good idea.
(`${VAR}` and `$VAR` mean the same thing, but only one of them is replaced).

I would probably either use `wrapProgram $out/lib/ant/bin --set ANT_HOME "..."` or just put `export ANT_HOME="..."` after the shebang in the script.

Here's the unsubstituted launcher script for easier viewing: https://gist.github.com/TomaSajt/485fc88337e768e2d065cc61eb0c4560
