From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] waagent: cleanups
Date: Thu, 14 Dec 2023 18:23:46 +0000
Message-ID: <274220.c1856365771@nixpkgs.nixlore.dev>
In-Reply-To: <274220@nixpkgs.nixlore.dev>
References: <274220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274220#issuecomment-1856365771
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the upstream package is designed to be installed from source via `python setup.py install`, instead of installing from a wheel.

Can we change the `format` to [other](https://github.com/NixOS/nixpkgs/blob/55520e0602239cf57799cc5eebcac2712b5728eb/pkgs/development/interpreters/python/mk-python-derivation.nix#L94) and provide a custom `installPhase`, which calls `python setup.py install --prefix $out`?
