From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid Two Sets of systemd Binaries in System Closure
Date: Fri, 20 Oct 2023 12:16:13 +0000
Message-ID: <261798.c1772633625@nixpkgs.nixlore.dev>
In-Reply-To: <261798@nixpkgs.nixlore.dev>
References: <261798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261798#issuecomment-1772633625
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You wrote on the commit message:

> Projects building with meson are currently installTargets. Map these to install tags, which are roughly equivalent. This allows projects to selectively install components.

A not so long time ago I came across a nasty bug: I treated `wafConfigureFlags` as _roughly equivalent_ to `configureFlags`. It caused a problem because some configureFlags are not recognized by waf.

https://github.com/NixOS/nixpkgs/pull/254111

Since then I do not recommend the reuse of flags.

So, I suggest an exclusive name for this:  `mesonInstallTags`.

Also, in tandem I will open a refactor PR of Meson, specifically capturing this issue.
