From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slackdump: init at 2.5.11
Date: Thu, 26 Sep 2024 18:19:07 +0000
Message-ID: <343156.c2377636920@nixpkgs.nixlore.dev>
In-Reply-To: <343156@nixpkgs.nixlore.dev>
References: <343156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343156#issuecomment-2377636920
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I wonder why ofborg fails.

Test failures on Darwin: `TestSession_saveUserCache` and `TestSession_GetUsers`. Both fail with `exec: "ioreg": executable file not found in $PATH`. `ioreg` is a Darwin system command to get a list of all the hardware devices. [man 8 ioreg](https://www.manpagez.com/man/8/ioreg/)

I would disable these tests on Darwin.
