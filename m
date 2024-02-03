From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Medical 3D Slicer
Date: Sat, 03 Feb 2024 20:29:21 +0000
Message-ID: <284537.c1925447913@nixpkgs.nixlore.dev>
In-Reply-To: <284537@nixpkgs.nixlore.dev>
References: <284537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/284537#issuecomment-1925447913
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, was trying to motivate myself to look into this as well. Thanks for your work already, I'll see what I can get working.

> I'm not sure it will require additional work to force it to use system python.

If the [fixup phase](https://nixos.org/manual/nixpkgs/stable/#ssec-fixup-phase) detect hard-coded executable paths like `#!/usr/bin/python3`, it will automatically patch them to match to the appropriate nix store path.

Not exactly sure what the right way would be concerning the `git clones`. I suppose packaging each of them will be necessary.  Someone already opened a ticket at https://github.com/Slicer/Slicer/issues/5271 a while back concerning NixOS.

Understanding the cmake flags can be tricky, I only see some archlinux packages mentioning the flag `Slicer_USE_SYSTEM_CTKAPPLAUNCHER` as a direct name, but there might be some automatic stuff going on in all the different layers of cmake.

I'll give your gitst a try.
