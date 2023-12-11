From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_compat: automatically discover libnvrm* on jetsons
Date: Mon, 11 Dec 2023 03:20:13 +0000
Message-ID: <273389.c1849261998@nixpkgs.nixlore.dev>
In-Reply-To: <273389@nixpkgs.nixlore.dev>
References: <273389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273389#issuecomment-1849261998
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Note that none of this is required with jetpack-nixos, because they control their libnvrm* and thus they can patchelf them

My approach so far has been to add the [CUDA drivers from jetpack-nixos](https://github.com/anduril/jetpack-nixos/blob/master/modules/default.nix#L124) to the `LD_LIBRARY_PATH` with a launcher application, [NixGL](https://github.com/nix-community/nixGL) style. This allows CUDA to be used on Ubuntu without loading any system libraries at all, which avoids any problems due to missing dependencies or incompatible glibc versions.

As jetpack-nixos is not part of Nixpkgs, it may be worth developing this approach into an external tool like NixGL. It's also useful for OpenGL and Vulkan, for that matter.

I'm not too sure that system paths like this belong in Nixpkgs. We don't seem to make any accommodations for non-NixOS x86_64 distributions, after all. Using a launcher in place of `/run/opengl-driver` seems to work pretty well for this.
