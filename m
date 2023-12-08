From: "paveloom" <paveloom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing python311Packages.libtorrent-rasterbar doesn't bring libtorrent into scope
Date: Fri, 08 Dec 2023 18:36:41 +0000
Message-ID: <272866.c1847650505@nixpkgs.nixlore.dev>
In-Reply-To: <272866@nixpkgs.nixlore.dev>
References: <272866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272866#issuecomment-1847650505
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After poking around a bit, I found that *some* of the Python modules that are created with the [`toPythonModule`](https://nixos.org/manual/nixpkgs/unstable/#topythonmodule-function) function are not loaded when installed globally (e.g., `libtorrent-rasterbar`, `nftables`, `ortools`, `snack`, etc.). There are packages using `toPythonModule` that somehow work, though (e.g., `lief`, `mercurial`, etc.). Don't know what the cause is.

That said, [Nixpkgs documentation](https://nixos.org/manual/nixpkgs/unstable/#ad-hoc-temporary-python-environment-with-nix-shell) suggests using `withPackages` for creating ad-hoc temporary Python environments.
