From: "BarrOff" <BarrOff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add ypbind-mt package
Date: Thu, 08 Aug 2024 20:42:51 +0000
Message-ID: <333099.c2276619530@nixpkgs.nixlore.dev>
In-Reply-To: <333099@nixpkgs.nixlore.dev>
References: <333099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333099#issuecomment-2276619530
X-GitHub-Login: BarrOff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Makefile has a hardcoded http url to a xml style sheet, see [here](https://github.com/thkukuk/ypbind-mt/blob/master/man/Makefile.am) and I see two solutions:

1. Disable this by commenting out that code (my initial solution)
2. Replace the http url with the `manpage/docbook.xsl` file from the `docbook-xsl-nons` package

By chance I tried the official release tarball from the repos release page and it worked without the problems I had with the `fetchFromGithub` code.
There the `configure` script automatically comments out the problematic lines.
It is also able to build the code without any custom configPhase/installationPhase settings.

I think this is the preferable solution and made a commit for this.

@AndersonTorres Do you see any remaining issues with the PR?
