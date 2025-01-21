From: "diniamo" <diniamo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] update umu-launcher: add attrs `extraLibraries` & `extraPkgs`
Date: Tue, 21 Jan 2025 10:11:10 +0000
Message-ID: <375423.c2604254580@nixpkgs.nixlore.dev>
In-Reply-To: <375423@nixpkgs.nixlore.dev>
References: <375423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375423#issuecomment-2604254580
X-GitHub-Login: diniamo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @diniamo please don't :-1: without leaving a review explaining your position

I did, twice, on the original PR. Both times it was ignored, so I see no point, but let's do it anyway then.

This makes sense for game launchers, because games may require arbitrary libraries to work. But that isn't the case for Windows games, since every dependency is either bundled in wine, or can only be installed in the wine prefix imperatively. Now considering that, and the fact that umu-launcher can only launch Windows games, we get that we wouldn't normally need extra packages in the FHS env. _If_ for some reason we do anyway, then that can be added as a `withSomething` option (this makes sense for the nvidia dxvk thing), or using `overrideAttrs` (this makes sense for the cursor fix, since it's a temporary workaround (?)).
