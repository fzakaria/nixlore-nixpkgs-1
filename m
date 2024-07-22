From: "ruro" <ruro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Mon, 22 Jul 2024 13:41:15 +0000
Message-ID: <326094.rc1686575013@nixpkgs.nixlore.dev>
In-Reply-To: <326094.rc1683545195@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev> <326094.rc1683545195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#discussion_r1686575013
X-GitHub-Login: ruro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/sitecustomize.py b/pkgs/development/interpreters/python/sitecustomize.py
> @@ -1,39 +0,0 @@
> -"""
> -This is a Nix-specific module for discovering modules built with Nix.
> -
> -The module recursively adds paths that are on `NIX_PYTHONPATH` to `sys.path`. In
> -order to process possible `.pth` files `site.addsitedir` is used.

My understanding is that the logic in `sitecustomize.py` was essentially manually emulating what normally happens with the correct base_prefix set, including the `.pth` logic.

Assuming this PR works as intended, then the `base_prefix` would be set to the output path of the `-env` python derivation and so the `${sys.base_prefix}/lib/python3.X/site-packages` directory (that includes all the required package files) would automatically be considered a site directory (and thus all the `.pth` files inside it would be executed when they are supposed to).
