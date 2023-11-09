From: "onemoresuza" <onemoresuza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unimatrix: init at unstable-2023-04-25
Date: Thu, 09 Nov 2023 11:56:11 +0000
Message-ID: <264716.c1803693805@nixpkgs.nixlore.dev>
In-Reply-To: <264716@nixpkgs.nixlore.dev>
References: <264716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264716#issuecomment-1803693805
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package does not have a [valid python version](https://github.com/pypa/setuptools/issues/3772), so `env.SETUPTOOLS_SCM_PRETEND_VERSION = version;` cannot be used --- see [guake](https://github.com/NixOS/nixpkgs/blob/e87a079d2b10d3d9a7e74a8a92406dc9eb19c792/pkgs/applications/terminal-emulators/guake/default.nix#L55C3-L55C44).

So `format = "setuptools";`, the default, is a no go --- see the [nixpkgs manual on python](https://nixos.org/manual/nixpkgs/stable/#python).

But since the program is just a python file, `format = "other";` can be used and a custom `installPhase` can be given like in [pdfdiff](https://github.com/NixOS/nixpkgs/blob/b4fa671f99aa0fb19748d4be4a9326ac03149c60/pkgs/applications/misc/pdfdiff/default.nix#L7C1-L7C1).
