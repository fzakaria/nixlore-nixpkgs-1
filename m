From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-format-unstable build can fail on GH checks
Date: Wed, 03 Apr 2024 15:54:48 +0000
Message-ID: <301268.c2034991869@nixpkgs.nixlore.dev>
In-Reply-To: <301268@nixpkgs.nixlore.dev>
References: <301268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/301268#issuecomment-2034991869
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pin the version of nixfmt and enable some sort of caching to avoid rebuilds

We did that with `nixpkgs-check-by-name`. 

1. Made [a release](https://github.com/NixOS/nixpkgs-check-by-name/releases/tag/0.1.0) that's a  gzip-compressed Nix Archive of the build closure.
2. [Use that archive in the workflow check](https://github.com/NixOS/nixpkgs/pull/297901).

Solves this specific problem.

Here's the [`scripts/release.sh`](https://github.com/NixOS/nixpkgs-check-by-name/blob/main/scripts/release.sh) that makes the release process relatively pain free.
