From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP nixosTests: no aliases allowed
Date: Thu, 23 Jan 2025 12:57:08 +0000
Message-ID: <370075.c2609743896@nixpkgs.nixlore.dev>
In-Reply-To: <370075@nixpkgs.nixlore.dev>
References: <370075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370075#issuecomment-2609743896
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's so bad about NixOS tests that (rightfully) don't eval?

Mostly that failing to eval [normalizes deviance](https://en.wikipedia.org/wiki/Normalization_of_deviance). If a test is "expected to fail", it does its job far less well than one that's not expected to fail.

The core reason that these names are there are for aliases, to provide a meaningful error message for users who are doing a big upgrade.

https://github.com/NixOS/nixpkgs/blob/798b378de5a91729b3465772eee0dd2a86b3fa42/pkgs/top-level/linux-kernels.nix#L289-L309

I don't know the line of code that imports pkgs for nixosTests, but setting `config.allowAliases = false` for that import would also accomplish that aim.
