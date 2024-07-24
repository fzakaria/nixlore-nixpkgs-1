From: "the-sun-will-rise-tomorrow" <the-sun-will-rise-tomorrow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failing to create a docker image with runAsRoot
Date: Wed, 24 Jul 2024 16:33:02 +0000
Message-ID: <325308.c2248451151@nixpkgs.nixlore.dev>
In-Reply-To: <325308@nixpkgs.nixlore.dev>
References: <325308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/325308#issuecomment-2248451151
X-GitHub-Login: the-sun-will-rise-tomorrow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One way to completely avoid this problem is to use another implementation of OverlayFS.

I opened https://github.com/NixOS/nixpkgs/pull/329696 which adds a new option, `useFUSEOverlayFS`, that switches the implementation of OverlayFS over to the older FUSE version, which does not have this problem.
