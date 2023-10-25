From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] make-derivation.nix: lib.warn if drv.__spliced missing
Date: Wed, 25 Oct 2023 05:23:36 +0000
Message-ID: <263082.c1778535379@nixpkgs.nixlore.dev>
In-Reply-To: <263082@nixpkgs.nixlore.dev>
References: <263082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263082#issuecomment-1778535379
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Explicitly used sets like buildPackages won't have a __spliced in packages

I think that's the point.  Those should *never* be used in depsFooBar.

They should only be used when you need to interpolate into a string, like `"${buildPlatform.lndir} ..."`
