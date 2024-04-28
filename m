From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `wineWowPackages`: No printers found
Date: Sun, 28 Apr 2024 16:39:11 +0000
Message-ID: <307042.c2081547368@nixpkgs.nixlore.dev>
In-Reply-To: <307042@nixpkgs.nixlore.dev>
References: <307042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/307042#issuecomment-2081547368
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we've seen around WineWOW trying to call into 64bit libraries

Technically, it's `pkgconfig` messing up.

From https://cache.nixos.org/log/i90aca03a805ad5ip6ckw6a9f2c1fs18-wine-wow-staging-9.7.drv
> configure: libcups 32-bit development files not found, CUPS won't be supported.

Anyway, to check if the cause is the same as GStreamer's, add `cups` to `pkgconfig64remove`.
