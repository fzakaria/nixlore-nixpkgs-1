From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {lib,python3Packages.}ndtypes: add `dev` output
Date: Sun, 19 Nov 2023 14:31:30 +0000
Message-ID: <268337.c1817872504@nixpkgs.nixlore.dev>
In-Reply-To: <268337@nixpkgs.nixlore.dev>
References: <268337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268337#issuecomment-1817872504
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`libndtypes` didn't as such need the split, but I considered it good hygene to just split it, considering it is not a python module. `mkDerivation` automatically fetches `dev` for all build inputs, but `nix-shell` does not. Python modules should be treated different since they customarily use the propagated inputs to ensure its dependencies are made available in the runtime environment such as ad-hoc `nix-shell`s.

Splitting `xnd`, a leaf package, would affect anyone who'd like to use it, whereas splitting `ndtypes`, a xnd-project internal library used in `gumath` and `xnd`, i think would affect nearly no one.

Preferably we'd put the header files a level down, i.e. `$out/include/${pname}/util.h` but don't know if this will break anything.
