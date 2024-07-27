From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.tempita: drop nose dependency
Date: Sat, 27 Jul 2024 00:29:08 +0000
Message-ID: <330004.c2253675288@nixpkgs.nixlore.dev>
In-Reply-To: <330004@nixpkgs.nixlore.dev>
References: <330004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330004#issuecomment-2253675288
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, the thing from 2021 is just a wheel of a version from 2013. Weird.

I favour dropping this and `sqlalchemy-migrate`. I was going to cite the small list of reverse dependencies on Wheelodex that I remembered seeing when I left my last comment but it looks like I made the site fall over by using it too much.

However, `openlp` depends on `sqlalchemy-migrate`. It is on an outdated version, and the latest upstream release does not use the dependency any more. So we’d have to bump that, or drop the package, which would be unfortunate as it seems like an actively‐maintained end‐user application.

@jorsn Would you be willing to update `openlp` to help unblock this?
