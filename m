From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.editdistpy: add tests
Date: Thu, 21 Mar 2024 22:51:17 +0000
Message-ID: <297794.c2013984845@nixpkgs.nixlore.dev>
In-Reply-To: <297794@nixpkgs.nixlore.dev>
References: <297794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297794#issuecomment-2013984845
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok - an easier way to do it (and perhaps a less confusing way) is to simply have the package `doCheck = false` by default (which should have the effect of removing check-dependencies) and then self-referencing the package in `passthru.tests`, overriding (using `overridePythonAttrs` in this case) `doCheck` to `true`.

In non-python packages you can make it even more elegant by self-referencing using the `finalAttrs.finalPackage` trick, but in a python package you're stuck having to do a fixed-point trick. See `python3.pkgs.packaging` package for an example of this being done.
