From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sqitchPg does not work on NixOS 23.11
Date: Wed, 20 Dec 2023 16:14:47 +0000
Message-ID: <275647.c1864760500@nixpkgs.nixlore.dev>
In-Reply-To: <275647@nixpkgs.nixlore.dev>
References: <275647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275647#issuecomment-1864760500
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at the stack trace, the program is unable to import `Getopt::Long` (which is a core module). This indicates that it is attempting to use an incompatible version that module. My guess is that sqitchPg on your system is for some reason being called with an older version of `perl` - from some kind of impurity.

Can you provide the shebang of /nix/store/bij7i7q4bwy5jr0a5kyb85hq9awnj8gv-sqitch-pg-1.4.0/bin/.sqitch-wrapped?
