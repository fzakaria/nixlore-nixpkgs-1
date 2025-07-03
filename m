From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typst-full: Typst environment with a full set of Typst packages
Date: Thu, 03 Jul 2025 01:21:48 +0000
Message-ID: <421686.c3030008096@nixpkgs.nixlore.dev>
In-Reply-To: <421686@nixpkgs.nixlore.dev>
References: <421686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421686#issuecomment-3030008096
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If create such a package just for automatic updates, I subjectively think it is not necessary and there is no need to solve the problem.

Defining it in a _separate_ package directory is currently just for the CI thing --- as it requires a different way of versioning and a dedicated update script (maybe there's a better way to structure this tho). However, I would argue there are more benefits to provide a `typst` environment with the full package set. This is similar to `texliveFull` package which precludes every TeX Live package, which is convenient for people who just want to compile their Typst docs with Nix without manually specifying a set of dependent packages. Additionally it makes sure that every typstPackage is instantiatable, as it is checked by the CI and depends on every Typst package.

Also I would like to make `typstPackages` a reliable and relatively up-to-date source for Typst packages, so that other tools (e.g., Typix https://github.com/loqusion/typix) would make better use of them.
