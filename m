From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolibarr: remove myself from maintainers
Date: Tue, 23 Jan 2024 03:28:26 +0000
Message-ID: <282908.c1905230655@nixpkgs.nixlore.dev>
In-Reply-To: <282908@nixpkgs.nixlore.dev>
References: <282908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282908#issuecomment-1905230655
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@flokli

> I'd rather have it deleted than having it in nixpkgs without someone maintaining it.

In general, an empty `maintainers` list will not cause the deletion of a package because
1. an empty `maintainers` list does not mean no maintenance
2. an empty `maintainers` list is totally valid
3. non-empty `maintainers` list does not mean good maintenance.

For 1, reasons are as follows:
- More maintenance/contribution are done by non-maintainers.  During 2023, there are [24409][2] PRs by non-maintainers, which is 1.46 times of [16674][3] PRs by maintainers.
- New maintainers are added to `maintainers` list.
- Previous PRs leading to an empty `maintainers` list do not delete the related package.  I have seen many those PRs and here is an [example][4].

For 2, our doc [says][1] `meta.maintainers` should be set.  Well, https://github.com/NixOS/nixpkgs/pull/262143 changed `should` to `must` for only new packages  three months ago without enough discussion.

For 3, here is an [example][5].  I think it is totally valid for the maintainer to not do much maintenance because he does not use the package any more.  Also, my friends and I have seen some (many?) irresponsive maintainers.


Even broken packages with an empty `maintainers` can remain in Nixpkgs.  I think that is what `meta.broken` exists for.  Users interested in a broken package will fix it and the broken one gives them a starting point.  Here is an [example][5].

---

@RaitoBezarius 
> It doesn't make sense to keep something, no matter how popular it is, if it's a piece of leaf software.

I do not think there is a policy about removing packages from Nixpkgs now.  Removing all leaf packages with an empty `maintainers` list does not look good to me.

A policy for that would be great.  The core of Nixpkgs, i.e., Nix, is much better than any other distributions (except Guix).  However, there are still things to learn from other distributions.  For example, this is how Gentoo [removes][6] a [package][7].

> Paging the people who touched it last time to give an opportunity for someone to step up and take over maintenance.

I only add myself to `maintainers` of packages which I use.  I do not use this package so I won't help here.

> it seems like people who may merge things on it does not share the same definition of the word maintenance, unfortunately

The context can be found [here][8].  He refers to me and I admit that I made a mistake.

Fortunately, I think we share the same definition of the word maintenance now.

[1]: https://github.com/NixOS/nixpkgs/commit/64db4d240e8f199e9f44fe1e4d0a1a297a98e76a
[2]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+-label%3A%2211.by%3A+package-maintainer%22++merged%3A2023-01-01..2024-01-01+-author%3Ar-ryantm+
[3]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+label%3A%2211.by%3A+package-maintainer%22++merged%3A2023-01-01..2024-01-01+-author%3Ar-ryantm+
[4]: https://github.com/NixOS/nixpkgs/pull/270662/files#diff-7872d30f561334b2bea308e9ae37530b1c1ebafd2a999b49e1045d27dd5d6b1fR47
[5]: https://github.com/NixOS/nixpkgs/pull/270344
[6]: https://wiki.gentoo.org/wiki/Project:Treecleaner/Policy
[7]: https://devmanual.gentoo.org/ebuild-maintenance/removal/index.html
[8]: https://github.com/NixOS/nixpkgs/pull/264661#issuecomment-1902744822
