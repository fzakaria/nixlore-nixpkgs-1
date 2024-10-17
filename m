From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libspatialite: added patch to wrap call to xmlNanoHTTPCleanup()
Date: Thu, 17 Oct 2024 16:02:31 +0000
Message-ID: <347724.c2419941914@nixpkgs.nixlore.dev>
In-Reply-To: <347724@nixpkgs.nixlore.dev>
References: <347724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347724#issuecomment-2419941914
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The comment by Sandro is mostly wrong. This has nothing to do with memory leaks. The call to xmlNanoHTTPCleanup is only required to pick up a changes to the HTTP_PROXY environment variable in long-running processes.

@nwellnhof thanks a lot for chiming it, it is very very much appreciated (and save us a lot of time).

So honestly, I don't think we should care much about the lack of update of HTTP_PROXY in a long running process (which should be already the exception with sqlite), for a feature that is probably not useful any more (as it never supported https anyway).

The code looks fine, and will probably help for other packages, including at least qgis. Thanks @b-rodrigues for your patience!
