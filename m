From: "Ylannl" <Ylannl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cgal: 5.6.2 -> 6.0.1
Date: Fri, 22 Aug 2025 07:50:10 +0000
Message-ID: <381225.c3213424904@nixpkgs.nixlore.dev>
In-Reply-To: <381225@nixpkgs.nixlore.dev>
References: <381225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381225#issuecomment-3213424904
X-GitHub-Login: Ylannl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What you _can_ do, however:
>
>     * Verify that (the rebased) patch still works against latest unstable
>
>     * Verify that no dependent package breaks because of this
>       > * [ ]  Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`.

I've done both: rebased on master from yesterday (see https://github.com/Ylannl/nixpkgs/tree/cgal6), and ran nixpkgs-review (see result below). I think most of the failures would build with cgal5. Should I update those packages to use cgal5? And then create a new PR?

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  18 packages failed to build:

- freecad
- kagen
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- openscad
- orca-slicer
- orca-slicer.debug
- prusa-slicer
- prusa-slicer.debug
- python312Packages.ifcopenshell
- python313Packages.ifcopenshell
- snis
- snis-unwrapped
- super-slicer-beta
- super-slicer-beta.debug
- vimPlugins.openscad-nvim

  33 packages built:

- appcsxcad
- cgal
- cloudcompare
- csxcad
- gplates
- libsForQt5.qcsxcad
- libsForQt5.qcsxcad.dev
- meshlab
- meshlab-unstable
- openems
- openmvs
- openscad-unstable
- python312Packages.cgal
- python312Packages.cgal.dist
- python312Packages.graph-tool
- python312Packages.gudhi
- python312Packages.gudhi.dist
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python312Packages.python-csxcad
- python312Packages.python-csxcad.dist
- python312Packages.python-openems
- python312Packages.python-openems.dist
- python313Packages.cgal
- python313Packages.cgal.dist
- python313Packages.graph-tool
- python313Packages.gudhi
- python313Packages.gudhi.dist
- python313Packages.python-csxcad
- python313Packages.python-csxcad.dist
- sfcgal
- super-slicer (super-slicer-latest)
- super-slicer.debug (super-slicer-latest.debug)
- valeronoi
