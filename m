From: "PapayaJackal" <PapayaJackal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] p7zip{,-rar}: swap build with symlinks to _7zz{,-rar}
Date: Fri, 11 Dec 2026 13:56:09 +0000
Message-ID: <511832.c7622707819@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832#issuecomment-7622707819
X-GitHub-Login: PapayaJackal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are quite a few packages that run p7zip on untrusted input automatically, i.e. Usenet downloaders like sabnzbd and nzbget.

The worst impacted by all these bugs by far is amavis which runs p7zip on mail attachments, which nixpkgs does not package, but some people might be packaging out-of-tree for their mailservers.

This should be tagged security and the old p7zip marked insecure and/or removed as soon as possible. Other distros like Debian and Ubuntu made the switch already.

cc @mweinelt @leona-ya @LeSuisse
