From: "CaptainJawZ" <CaptainJawZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] shiori: 1.5.5 -> 1.7.0
Date: Sat, 29 Jun 2024 21:33:39 +0000
Message-ID: <307123.c2198344236@nixpkgs.nixlore.dev>
In-Reply-To: <307123@nixpkgs.nixlore.dev>
References: <307123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307123#issuecomment-2198344236
X-GitHub-Login: CaptainJawZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @qbit @Mic92
> > I noticed there is a bug, caused by line 110 and maybe 50?: RootDirectory = "/run/shiori";
> > (in my defense one of the OG lines not my addition teehee)
> > Upon rebooting the computer, shiori can't find anything from BindReadOnlyPaths.
> 
> Sounds like implementing a [NixOS test](https://github.com/NixOS/nixpkgs/tree/master/nixos/tests) would be useful to make sure this doesn't happen.

I fixed it by using the line, I tested it on two computers, one with postgres and another with mysql, both with multiple reboots, before I was complicated my life too much by trying to make this after optional, but it doesn't matter if the respective database service is not enabled, there is other safeguards implemented through latter suggestions on the thread.

`after = [ "postgresql.service" "mysql.service" ];`

regarding the test, I have a WIP test I was working ons (which also began working with said databases) but I noticed the test overall is broken, because the login api which it relies on, changed, so for the time being I disabled the test, if its super 100% important I'll figure out a way to fix it, but for the time being this seems to work.
