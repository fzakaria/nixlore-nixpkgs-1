From: "kini" <kini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: acl2
Date: Fri, 04 Oct 2024 18:54:50 +0000
Message-ID: <346392.c2394378587@nixpkgs.nixlore.dev>
In-Reply-To: <346392@nixpkgs.nixlore.dev>
References: <346392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/346392#issuecomment-2394378587
X-GitHub-Login: kini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> There have been occasions when an ACL2 bug only showed up with one of those Lisps; so, it is a good idea to build ACL2 in each of them from time to time, when feasible.
>
> Upstream doesn't even guarantee any particular compiler (like SBCL) to work, which means that the build process in nixpkgs indeed doesn't follow the upstream specification.
>
> It's good that this issue was opened, since whoever packaged it, didn't do it right.

I think you're quite misreading the intent of that statement, which is from [the ACL2 developer docs](https://www.cs.utexas.edu/~moore/acl2/current/combined-manual/index.html?topic=ACL2____DEVELOPERS-GUIDE-BUILD). First of all, it's aimed at developers of ACL2, not users or distro maintainers trying to build it:

> This guide is NOT intended for the full ACL2 user community. Rather, it is intended for experienced ACL2 users who may wish to become ACL2 developers, that is, to contribute to the maintenance and enhancement of the ACL2 source code. Don’t waste your time here unless you’re an ACL2 developer, or intending to become one!

The particular statement you quoted is saying that in order to discover ACL2 bugs so that they can be fixed, it's important **for upstream developers** to make sure to build ACL2 against many different Lisps for testing purposes. It is certainly not a statement that "upstream doesn't guarantee any particular compiler to work". Obviously it's a best-effort "guarantee", and sometimes Lisps will introduce breaking changes like what has apparently happened with SBCL, but the upstream devs then try to adapt to those changes and commit fixes and workarounds to the ACL2 source code.
