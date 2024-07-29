From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifcopenshell: 240611 -> 0.7.10, fix build and activate most tests
Date: Mon, 29 Jul 2024 08:58:14 +0000
Message-ID: <312381.c2255378718@nixpkgs.nixlore.dev>
In-Reply-To: <312381@nixpkgs.nixlore.dev>
References: <312381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312381#issuecomment-2255378718
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for tackling this. I know building IfcOpenShell is not easy.

indeed 😅 

> Do you want to take over, @autra?

I can take over indeed, as I will be working with ifc files at least for a year (maybe longer).

> I'm a bit confused about the versioning. The fetched code seems to be from v0.7.10 but you reference a v0.8.0 Makefile in the comments (which is probably OK as it builds and the executables seem to run). The built IfcConvert also reports itself as 0.8.0. What is going on here?

Honestly... me too. `ifcopenshell` seems to have 3 parallel versioning systems: blenderbim (the blender plugin), ifcopenshell-python and ifcopenshell alone. As I need python binding, I use ifcopenshell-python tags, and in the last tag, the native part is already bumped as 0.8.0.

Their release process [looks very odd to me](https://github.com/IfcOpenShell/IfcOpenShell/blob/v0.8.0/src/ifcopenshell-python/Makefile#L121). It seems that they are constructing a wheel by downloading the previous release build from s3 and copying the so and wrapper.py from there. This sounds like a very very bad practice security-wise (who is uploading to this s3 bucket?), and it's really asking for a xy-type of security issue if you ask me!

So my understanding is that they "propagate" the .so (and wrapper.py) from the latest v0.x.0 tag to each intermediate python release. If we want to mimic this behaviour, we should create a native ifcopenshell derivation built from this tag, then copy the .so from this to each python3xxPackages.ifcopenshell. The problem is that we then have a python version mismatch problem that I didn't manage to solve because the native part still needs python to build its .so and wrapper.py.

I guess we should suggest something saner upstream, but I'm not even sure what.

For now, I've decided to take everything from the python tag, but I can try again the split between native package and python packages if you have a solution to my python version mismatch issue.

What do you think about all that?
