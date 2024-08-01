From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 13:30:25 +0000
Message-ID: <331355.c2263052263@nixpkgs.nixlore.dev>
In-Reply-To: <331355@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#issuecomment-2263052263
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should nexusmods-app-unfree be renamed nexusmods-app-rar in line with that? We probably wouldn't need an alias for very long given how new the package is.

I think probably not.  It only really exists as a variant because there's no free way to support rar.  In the event that that changes, we'd probably just deprecate -unfree.

> I considered adding a pname argument to the package but wasn't sure if that was the "done thing" instead of using overrideAttrs

One minor argument against `overrideAttrs` is that if the package ever switched to use `name` instead of `pname`, the override would have no effect.  Having it in the package args is a hint that it's overridden.  There are a few examples around if you search for `pname ? "`, e.g. `pname ? "gnuradio"`.

> maybe it isn't important to change the pname for the nexusmods-app variant that has RAR support?

I think this could also be fine.

> Is it better to use callPackage or override for package variants? I'd assumed the latter was preferred.

I would have actually thought the former, because of how splicing works in `callPackage`.  Don't take my word for it though, because I don't fully understand all of the details.  Also, the differences are probably not a practical concern for this package.

There's so much variety in all-packages that realistically any of these options are probably okay.
