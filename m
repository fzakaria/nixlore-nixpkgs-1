From: "nathan-gs" <nathan-gs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ebusd service sets all logs to `notice`-level
Date: Wed, 28 Feb 2024 19:36:22 +0000
Message-ID: <292131.c1969709538@nixpkgs.nixlore.dev>
In-Reply-To: <292131@nixpkgs.nixlore.dev>
References: <292131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/292131#issuecomment-1969709538
X-GitHub-Login: nathan-gs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bobrippling I see this more as an issue with the [ebusd upstream](https://github.com/john30/ebusd). Their [docs](https://github.com/john30/ebusd/wiki/2.-Run#log-options) are clear, it should work:
> --log=AREAS:LEVEL
> Only write log for matching AREAs (main|network|bus|update|other|all) below or equal to LEVEL (error|notice|info|debug) [all:notice].
> This is an alternative form to using --logareas/--loglevel and allows to specify an individual level for each area by using the option multiple times. E.g. for having only bus messages in info level and all other in error level, use --log=all:error --log=bus:info.

I do see your issue and I'm wondering if it would be better to leave out the `all` directive (since we specified all others).
