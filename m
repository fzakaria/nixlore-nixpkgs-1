From: "purepani" <purepani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: Build as a standalone without Python
Date: Sat, 23 Nov 2024 03:43:58 +0000
Message-ID: <357113.c2495278904@nixpkgs.nixlore.dev>
In-Reply-To: <357113@nixpkgs.nixlore.dev>
References: <357113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357113#issuecomment-2495278904
X-GitHub-Login: purepani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> See comment in the ruff package [#358029 (review)](https://github.com/NixOS/nixpkgs/pull/358029#pullrequestreview-2455075925)
> 
> But same idea here, you're creating duplication and going astray of what upstream intends. This will cause issues further down the line.

We shouldn't include python when it isn't a build requirement, especially when these tools not only can, but also are commonly be used without python at all. 

You can just follow other package's lead and have a top level `ruff` and `uv`, and keep and have `pythonPackages3.uv` and `pythonPackages3.uv` be the only ones with python deps(i.e., what this pr is doing).   
See examples:
https://github.com/NixOS/nixpkgs/blob/d92e4e2f270b3417dc91182eb11612f97b635986/pkgs/top-level/python-packages.nix#L18295-L18297

https://github.com/NixOS/nixpkgs/blob/d92e4e2f270b3417dc91182eb11612f97b635986/pkgs/top-level/python-packages.nix#L6414C3-L6417C6
