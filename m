From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autoconf-archive: Fix build on FreeBSD
Date: Tue, 21 May 2024 07:31:22 +0000
Message-ID: <311760.c2121947072@nixpkgs.nixlore.dev>
In-Reply-To: <311760@nixpkgs.nixlore.dev>
References: <311760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311760#issuecomment-2121947072
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I investigated the consequences of the uname patch some more.

It looks like `autoreconfHook` DOES solve the same problem as the [uname patch hook in stdenv](https://github.com/NixOS/nixpkgs/pull/311795/files#diff-4b5da784f51cdf538452c429273232dce5d0155b75dd461ab67c0d7665c07322) that necessitates the texinfo package being added here, on account of [this very recent autoconf commit](https://git.savannah.gnu.org/cgit/config.git/commit/?id=e4786449e1c26716e3f9ea182caf472e4dbc96e0). I set up a branch that removes the stdenv hook and instead just adds autoreconfHook to everything that will take it, and just does the patch inline for everything else. Unfortunately, due to the nature of stdenv, this was 36 packages changed, of which 17 of them were unable to use autoreconfHook. I think we would just be better just doing it the way I was doing it initially, with the stdenv hook. I can add a comment with the nature of this dependency.
