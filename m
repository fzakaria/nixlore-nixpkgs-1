From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 12 May 2025 15:09:58 +0000
Message-ID: <406306.c2872966587@nixpkgs.nixlore.dev>
In-Reply-To: <406306@nixpkgs.nixlore.dev>
References: <406306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/406306#issuecomment-2872966587
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about just bringing back `arrow-cpp: 19.0.1` for Ceph, and getting rid of it when there's an upstream release with the fix?
> 
> Especially when the upstream bug is only 1 day old and the upstream PR is only 6 days old, not-yet-reviewed, and touches crypto, I am not very eager to pick that patch into production clusters.

True. That was my first thought, but I happened to find the PR more or less by accident and tried to build it. Since it doesn't work I was about to look into bringing back arrow 19, though the way it's structured seems like more than just some `.overrideAttrs`.
If by "bring back" you mean having 19 and 20 live alongside in nixpkgs.

> > If everything goes well I'm going to open a PR with the [vendored patch](https://git.shell.bsocat.net/infra/tree/nixpkgs/patch/ceph-0001-compatibility-patch-for-arrow-cpp-v20.patch?id=7d7ad3a3f1220a7bc4b9871c99edda18e73efabd).
> 
> That link does not resolve for me.

Most of my infra is IPv6-only, I bet it's that?
