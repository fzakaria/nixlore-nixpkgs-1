From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.setuptools, thrift: Fix setuptools to give thrift python 3.12 support
Date: Fri, 19 Jul 2024 12:35:57 +0000
Message-ID: <328415.c2239044277@nixpkgs.nixlore.dev>
In-Reply-To: <328415@nixpkgs.nixlore.dev>
References: <328415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328415#issuecomment-2239044277
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I understand it `setuptools` really doesn’t want people to use their provided `distutils` which is for their internal use only. Admittedly, exposing it like they do seems contrary to that, but we should probably do a sweep like https://github.com/NixOS/nixpkgs/issues/326513 to ensure we get rid of this ecosystem wart sooner rather than later.

I’m ambivalent between this and #328379. I prefer to source our `distutils` from `setuptools` to ensure that the versions match, but I’m also sympathetic to having an explicit dependency to flag up legacy code, especially in the context of trying to do a treewide sweep. My ideal would probably be to have a separate package that does the `ln -s` trick this one does to combine what I see as the virtues of the two approaches. On the other hand, this PR makes our behaviour in line with pretty much every other distribution of Python 3.12 out there, which has its own merits.
