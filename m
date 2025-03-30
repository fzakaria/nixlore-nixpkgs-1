From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pulumi: 3.156.0 -> 3.162.0
Date: Sun, 30 Mar 2025 17:18:34 +0000
Message-ID: <393740.c2764654627@nixpkgs.nixlore.dev>
In-Reply-To: <393740@nixpkgs.nixlore.dev>
References: <393740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393740#issuecomment-2764654627
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's not immediately clear to me, why we need such a big update script - and there is no explanation anywhere.

We have to update 5 hashes (`fetchFromGitHub` hash and 4 hashes from different `go.mod` files) across 4 packages.

This could be simplified if we had `fetchGoModules` to fetch multiple `go.mod` files in `pulumi` package (in fact, I have a draft implementation of `prefetch-go-modules` tool and `fetchGoModules` function at https://github.com/tie/nixpkgs/blob/1b9934bbf8217e3fde10b196bc5872b7c2a4573a/pkgs/by-name/pr/prefetch-go-modules/fetcher.nix, but it’ll probably take months before this will be available in Nixpkgs).

It’s not obvious to me how to apply [experimental-update-script-combinators](https://github.com/NixOS/nixpkgs/blob/master/pkgs/common-updater/combinators.nix) here. I assume a sequence of `nix-update-script` followed by `update-source-version --ignore-same-version` for `pulumiPackages.pulumi-{go,nodejs,python}`?
