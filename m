From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbqa: move to python3Packages.nbqa
Date: Sun, 22 Sep 2024 00:40:31 +0000
Message-ID: <343376.c2365380651@nixpkgs.nixlore.dev>
In-Reply-To: <343376@nixpkgs.nixlore.dev>
References: <343376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343376#issuecomment-2365380651
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I am not 100% sure, why does this happen, since it does specify `python3.pkgs.setuptools` as its `build-system`.

Me neither. In particular I can reproduce this by replacing every `python3` with `python311` in `pkgs/by-name/nb/nbqa/package.nix`.
EDIT: Figured it out. It's because blacken-docs is using a different version of Python.
