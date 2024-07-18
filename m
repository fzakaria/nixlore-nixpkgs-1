From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Python venv creation
Date: Thu, 18 Jul 2024 21:49:31 +0000
Message-ID: <326094.rc1683545195@nixpkgs.nixlore.dev>
In-Reply-To: <326094.patch.2472acfa2b23@nixpkgs.nixlore.dev>
References: <326094@nixpkgs.nixlore.dev> <326094.patch.2472acfa2b23@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326094#discussion_r1683545195
X-GitHub-Login: wegank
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

Does dropping `sitecustomize.py` mean that packages whose correct behavior relies on `.pth` files (like `setuptools` as discovered in https://github.com/NixOS/nixpkgs/pull/326321#discussion_r1675743173) would be broken? Or have I overthought this?
