From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: add libintl dependency on FreeBSD
Date: Sun, 26 May 2024 10:28:20 +0000
Message-ID: <313893.r2079567967@nixpkgs.nixlore.dev>
In-Reply-To: <313893@nixpkgs.nixlore.dev>
References: <313893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313893#pullrequestreview-2079567967
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

> The makefile actually contains the explicit example of FreeBSD as a platform you have to explicitly add -lintl on!

Not 100%.

The `Makefile` for tzdata contains:

```
# Non-default libraries needed to link.
# On some hosts, this should have -lintl unless CFLAGS has -DHAVE_GETTEXT=0.
LDLIBS=

# Add the following to an uncommented "CFLAGS=" line as needed
# to override defaults specified in the source code or by the system.
[...]
#  -DHAVE_GETTEXT if gettext works (e.g., GNU/Linux, FreeBSD, Solaris),
#	where LDLIBS also needs to contain -lintl on some hosts;
#	-DHAVE_GETTEXT=0 to avoid using gettext
```

I can't judge the "why", i.e. whether FreeBSD is one of "those hosts", but the "how" seems good. But given that it fixed things for you, the "why" seems pretty close.

Reviewed-by: wolfgangwalther <wolfgangwalther@users.noreply.github.com>
