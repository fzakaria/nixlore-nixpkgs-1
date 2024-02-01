From: "Eisfunke" <Eisfunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon package will break on next release due to change to yarn lockfile v2
Date: Thu, 01 Feb 2024 18:11:01 +0000
Message-ID: <277697.c1921926496@nixpkgs.nixlore.dev>
In-Reply-To: <277697@nixpkgs.nixlore.dev>
References: <277697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/277697#issuecomment-1921926496
X-GitHub-Login: Eisfunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is much more worrying now that a critical Mastodon security advisory has been released: [GHSA-3fjr-858r-92rw](https://github.com/mastodon/mastodon/security/advisories/GHSA-3fjr-858r-92rw)

[I thought so too at first](https://inductive.space/@eisfunke/111855793021593816), but it's fine.

The security patch has been backported to the stable 4.2 branch, which still has the old lockfile, so there's no problem there. Indeed someone has already committed the latest stable version 4.2.5 with the security fix:

https://github.com/NixOS/nixpkgs/commit/48bc814c7b900cba2e6f393dd4c01a6df23b0123

So this issue still just a blocker for updating to 4.3 once that's released.
