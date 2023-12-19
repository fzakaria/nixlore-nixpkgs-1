From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: USB scanner does not work because SANE tries to write to lock file in /nix/store
Date: Tue, 19 Dec 2023 10:28:26 +0000
Message-ID: <273280.c1862502149@nixpkgs.nixlore.dev>
In-Reply-To: <273280@nixpkgs.nixlore.dev>
References: <273280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273280#issuecomment-1862502149
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Other nixpkgs packages also set "--localstatedir=/var".
>
> Maybe nixpkgs should do this automatically for all autoconf packages?
> [...]
> However, trying the workaround fails the build at step:
>
> /nix/store/q1c2flcykgr4wwg5a6h450hxbk4ch589-bash-5.2-p15/bin/bash /build/sane-backends-1.2.1/install-sh -d -m 775 /var/lock
> mkdir: cannot create directory '/var': Permission denied

I think that's the reason it isn't being done by default, because upstream build systems try to create directories inside the runtime state directory at install time.

So we're trading build time successes for runtime failures.

A similar situation exists with /etc (sysconfdir), where I think the default should be /etc, but nixpkgs uses $prefix/etc because it has a higher success rate at build time.
