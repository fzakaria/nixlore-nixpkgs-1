From: "AleXoundOS" <AleXoundOS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix venv creation in Python environments
Date: Sun, 11 Feb 2024 02:27:58 +0000
Message-ID: <275701.c1937398425@nixpkgs.nixlore.dev>
In-Reply-To: <275701@nixpkgs.nixlore.dev>
References: <275701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275701#issuecomment-1937398425
X-GitHub-Login: AleXoundOS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```shell
> # build using nixpkgs master branch
> > nix-build \
>   -E '{pkgs ? import <nixpkgs> {}}: pkgs.python3.withPackages (ps: [ps.requests])' \
>   -o classic
> /nix/store/g8r3c4fwrl5gzz2qybj3i7s5119q8qs2-python3-3.10.12-env
> ```
_(Maybe a bit an off-topic:)_ is the `classic/lib/python3.10/site-packages` directory built this way by Nix guaranteed to be a trustful source of python packages for python interpreters outside of Nix (e.g. AWS Lambda?)? I checked a few packages and they seem to be identical to the ones provided by PyPi website. Surely, exception is the python modules which call some binaries from /nix/store, so such code might be patched in nixpkgs.
Or maybe there is a better way to reproducibly create python packages bundles?
