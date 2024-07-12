From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qutebrowser
Date: Fri, 12 Jul 2024 03:20:07 +0000
Message-ID: <326248.c2224349775@nixpkgs.nixlore.dev>
In-Reply-To: <326248@nixpkgs.nixlore.dev>
References: <326248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326248#issuecomment-2224349775
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue isn't as simple as adding setup tools. Actually the build itself is working fine with newer versions of python. The issue was coming from the `installPhase` which uses the upstream Makefile to install, primarily to preserve the logic of installing all the extra scripts, man page, etc.

I worked out a fix to simply patch the makefile to call pip install instead of setup.py and it works. Apparently the latter makes internal calls to distutils cause there are none in qutebrowsers source.

In any case, I'll open a PR shortly, just wanna do some additional cleanup while I'm at it.
