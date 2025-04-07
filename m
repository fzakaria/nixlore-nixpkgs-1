From: "thefossguy" <thefossguy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixosTests: init cosmic modules
Date: Mon, 07 Apr 2025 04:11:22 +0000
Message-ID: <396506.c2781970873@nixpkgs.nixlore.dev>
In-Reply-To: <396506@nixpkgs.nixlore.dev>
References: <396506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396506#issuecomment-2781970873
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Merging this will fix the cache miss.
> 
> You mean merging the other PR (#395817). I am just [building the tests](https://github.com/JohnRTitor/nixpkgs-review-gha/actions/runs/14300443387).

No. At the moment, the `cosmic-comp` package is built with XWayland support by Hydra because that's what is in the package definition. But the NixOS module has an _unconditional override_ to disable XWayland support for the `cosmic-comp` package. That's what is triggering a rebuild on users' machines. But hydra isn't consuming the overridden package in any way, hence causing the cache miss.

So, if we add a test, hydra will build that overridden `cosmic-comp` package and we will resolve the cache miss that way. But ideally we want to merge #395817 too because it removes an unnecessary "build flag" (`useXWayland`).
