From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ifcopenshell build is broken
Date: Fri, 17 May 2024 07:42:13 +0000
Message-ID: <312380.c2116945343@nixpkgs.nixlore.dev>
In-Reply-To: <312380@nixpkgs.nixlore.dev>
References: <312380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/312380#issuecomment-2116945343
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To give a bit of context, I need ifc support in freecad and that needs ifcopenshell. I see that ifcopenshell is more or less considered as a python package (the derivation is wrapped in a `buildPythonPackage`. As I actually want the .so at the end, will this be a problem for me later?

But first, I need to fix the build. I've made progress, adding some missing deps:

- libgmp
- libmpfr
- cgal (I need to check why I needed this one)

I might have a problem with the linker needing -libstdc++ flag, but I see this error only when the number of jobs is > 1. I'll see this later.

The error I'm currently facing with `make -j1` is with libhdf5:

- [build with hdf5 disabled is currently broken upstream](https://github.com/IfcOpenShell/IfcOpenShell/issues/1815#issuecomment-2072264883). I'm considering opening a PR with the suggested change and adding a patch in the build process for this
- that being said, it'd be nice to be able to build it with hdf5 support! I'm currently working on this (more exactly, trying to work around ifcopenshell assumptions about lib structure)

At the end, what is the best practice considering build options? Should I create `withFoo` boolean args for the derivation? Or should we activate all that we can by default? 

Thanks!
