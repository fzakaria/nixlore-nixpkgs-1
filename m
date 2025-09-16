From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] stdenv: pURL implementation
Date: Tue, 16 Sep 2025 21:53:11 +0000
Message-ID: <421125.c3300467232@nixpkgs.nixlore.dev>
In-Reply-To: <421125@nixpkgs.nixlore.dev>
References: <421125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421125#issuecomment-3300467232
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Similar to me with dependency-track dashboard. Without valid pURL spec can not match software repositories to check latests software versions.
>
> Vulnerabilities use CPE and package info use pURL (AFAIK)

I’m not saying there isn’t value in having some concept of package identity. I maintain a Node-based package out of tree, and I’d certainly like to have better visibility into whether any of its dependencies have problems.

To provide feedback that’s more relevant to this design: do packages have only one identity, or can they have multiple? Specifically, should `meta.identifiers.purl` be a list? Is it meaningful or useful that a package be identified (for example) as `pkg:github/pola-rs/polars@1.33.1` and `pkg:pypi/polars@1.33.1` and `pkgs/nix/polars@1.33.1?drvpath=<etc>`?
