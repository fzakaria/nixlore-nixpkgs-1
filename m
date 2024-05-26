From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] testers.lycheeLinkCheck: init
Date: Sun, 26 May 2024 21:07:14 +0000
Message-ID: <298665.rc1615327607@nixpkgs.nixlore.dev>
In-Reply-To: <298665.rc1615215993@nixpkgs.nixlore.dev>
References: <298665@nixpkgs.nixlore.dev> <298665.rc1615215993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298665#discussion_r1615327607
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/testers/lychee.nix b/pkgs/build-support/testers/lychee.nix
> @@ -0,0 +1,49 @@
> +deps@{ formats, lib, lychee, stdenv, writeShellApplication }:
> +let
> +
> +  # See https://nixos.org/manual/nixpkgs/unstable/#tester-lycheeLinkCheck
> +  # or doc/builders/testers.chapter.md
> +  lycheeLinkCheck = {
> +    site,
> +    remapUrl ? null,

I've replaced it by the `remap` argument, which is more general, correctly documented (regex!) and about as easy to use for the original use case of `remapUrl` but without catching users in an overly specific solution.
