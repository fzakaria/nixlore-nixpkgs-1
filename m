From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.meta.platformMatch: expand to partial systems without parsed & change some packages to using meta.badPlatforms
Date: Tue, 26 Nov 2024 17:21:37 +0000
Message-ID: <348192.rc1858955773@nixpkgs.nixlore.dev>
In-Reply-To: <348192.rc1858923693@nixpkgs.nixlore.dev>
References: <348192@nixpkgs.nixlore.dev> <348192.rc1858923693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348192#discussion_r1858955773
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix

The Nixpkgs manual already says we should use `badPlatforms` instead of `broken = …platform conditional…`. FWIW. I think it gives us a nice delineation: `platforms` is some approximation of what upstream supports, perhaps modulated by what we think we could theoretically support; `badPlatforms` are `platforms` that currently we know we do not in practice support for one reason or another. `broken` is an opaque boolean that tooling can’t show usefully, which makes it worse than `badPlatforms` for this purpose. It does mean that you can’t use `badPlatforms` to do a simple set subtraction on `platforms`, but we have other ways to do that and that use‐case is rarer, so it seems okay to me, as long as we can get everyone on the same page.

And things can be broken based on conditions other than the host platform, so `broken` still has to exist.
