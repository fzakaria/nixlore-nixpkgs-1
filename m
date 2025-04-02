From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdigidocpp: drop xercesc and xsd, drop xsd entirely
Date: Wed, 02 Apr 2025 19:35:16 +0000
Message-ID: <395543.c2773530021@nixpkgs.nixlore.dev>
In-Reply-To: <395543@nixpkgs.nixlore.dev>
References: <395543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395543#issuecomment-2773530021
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > xsd is outdated and unmaintained upstream, stopped building in nixpkgs,
> 
> Upstream looks active: https://www.codesynthesis.com/products/xsd/ https://www.codesynthesis.com/pipermail/xsd-announcements/2023/000043.html https://www.codesynthesis.com/pipermail/xsd-announcements/2024/000044.html
> 
> > cc @mmahut @kn
> 
> That's not me.
> 
> The libdigidocpp bits are certainly right. On OpenBSD I did the update to 4.1.0 when it came out and it builds without xsd (I just forgot to remove the dependency).

I can also just drop the unused dependencies, and mark xsd as broken. Not really aiming to attempt bumping and hoping it'll fix it, just for the eventuality of someone using this outside of nixpkgs.

Even if upstream did a few more releases, it hasn't been touched in nixpkgs for years, is not referenced anywhere else, and also one of the only two remaining packages using `gcc9Stdenv`, so I'd rather see it removed.
