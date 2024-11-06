From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: kitty
Date: Wed, 06 Nov 2024 23:11:38 +0000
Message-ID: <353489.c2460978124@nixpkgs.nixlore.dev>
In-Reply-To: <353489@nixpkgs.nixlore.dev>
References: <353489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353489#issuecomment-2460978124
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Darwin sandbox works with many packages, but it also doesn’t work with many others, and Hydra does not build packages with sandboxing. Because we don’t have proper namespaces like Linux, we can’t virtualize as many resources; the sandbox forbids access to some things that would be safely namespaced on Linux, and permits access to shared resources that can be problematic (e.g. `/tmp`). Stuff tends to break randomly, too, as libraries are modified. Right now, off the top of my head, `rustc`, `python3Packages.pycairo`, `moltenvk` and `fish` don’t build with sandboxing, and IIRC a recent OpenSSL bump meant a lot of things now require `sandbox = relaxed` rather than `sandbox = true`.

So unfortunately I wouldn’t say it’s true that Nixpkgs packages must build with the sandbox on in Darwin. I do run with it turned on on my local machine, and the community builder uses the `relaxed` sandbox by default, but I regularly have to turn it off for certain packages. Workarounds to make stuff build inside the sandbox on macOS are welcome, but I think we would only be able to use it on Hydra with more of an escape hatch or by making improvements to the sandbox itself (which may unfortunately involve weakening it in some way), at least unless we went on a long patching spree. Turning it on by default on end‐user machines is likely more practical than Hydra, since every cached build shields the user from potential sandboxing issues, which helps it seem like it’s more reliable than it really is.
