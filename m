From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dovecot: 2.3.21.1 -> 2.4.0
Date: Wed, 02 Apr 2025 15:05:15 +0000
Message-ID: <388463.c2772889336@nixpkgs.nixlore.dev>
In-Reply-To: <388463@nixpkgs.nixlore.dev>
References: <388463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388463#issuecomment-2772889336
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all - thanks for the review, I really appreciate it!

> This is becoming a huge change

yeaaaah on one hand you can set all of the module options using `settings` now, but supporting these options on 2.3 and 2.4 will significantly ease the burden of upgrading for Nix users so I might as well... And yeah, I'm really not looking forward to that rebase :p

> Also, we should allow inserting !include statements into the file, for files generated at runtime for example, or some form of secrets that shouldn't be in the store.

I've been thinking about keeping the `extraConfig` option... I vaguely remember reading somewhere that dovecot parses options in the order they appear in the config file - can't immediately find it again though. This would also allow people to use `!include` - either this or creating an `includeFiles` option would work.
