From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] davinci-resolve and davinci-resolve-studio: fix panel support and add missing applications
Date: Mon, 06 Jan 2025 12:09:10 +0000
Message-ID: <370719.c2572982247@nixpkgs.nixlore.dev>
In-Reply-To: <370719@nixpkgs.nixlore.dev>
References: <370719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370719#issuecomment-2572982247
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your contribution. Please read the [contributing guide](https://github.com/NixOS/nixpkgs/blob/d86ae899d2909c0899e4d3b29d90d5309771e77c/CONTRIBUTING.md), in particular the section on commit conventions. The commits here need to be renamed to match convention, as well as be atomic and semantic. The PR is a bit difficult to review as-is, as there are a lot of redundant commits, and not all commits are explained by their commit message, so it’s challenging to understand why some things are being changed.
> 
> I added some inline comments but stopped quickly as it was, as above, challenging to follow along.
> 
> TL;DR: Please reorganize so commits are smaller, discrete changes that are independently useful, rather than having commits make many unrelated changes. Also avoid having commits that only fix issues with earlier ones—instead amend-in the changes. There’s a lot of detail in the PR description—instead much of that should be in the discrete commit messages so it’s easy to follow and link the why to the what.

Thanks for the review. I understand, this is my first contribution to nixpkgs, so I'm not used to the conventions.

I'm not sure how to split into independent commits. There are basically two parts: supporting the other utilities, and fixing the panel udev issues. Supporting the other utilities requires separating out the FHS environment into a separate derivation, which needs some reorganization. Supporting the panel setup tool without fixing the panel udev issues doesn't make sense, and fixing the udev issues and then reorganizing them anyway in the next commit also doesn't seem useful.
