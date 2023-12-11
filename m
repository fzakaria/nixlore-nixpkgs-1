From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cuda_compat: automatically discover libnvrm* on jetsons
Date: Mon, 11 Dec 2023 14:31:25 +0000
Message-ID: <273389.c1850196832@nixpkgs.nixlore.dev>
In-Reply-To: <273389@nixpkgs.nixlore.dev>
References: <273389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273389#issuecomment-1850196832
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My approach so far has been to add the [CUDA drivers from jetpack-nixos](https://github.com/anduril/jetpack-nixos/blob/master/modules/default.nix#L124) to the LD_LIBRARY_PATH with a launcher application, [NixGL](https://github.com/nix-community/nixGL) style. This allows CUDA to be used on Ubuntu without loading any system libraries at all,

We're yet to see how reliable that is: if your Ubuntu came with a different l4t-core release than the nixos-jetpack you're taking the package from, your `libnvrm*` may not be necessarily compatible with the kernel. I don't even know what exactly they are honestly. If we were to look into reusing nixos-jetpack's l4t-core and linking these libraries directly, we'd have to just test for compatibility ourselves, over a matrix of jetpack versions for the kernel and for the libraries. Also note that the legal status of the debs is kind of unclear

EDIT: to reiterate, that's not an issue when using jetpack-nixos instead of ubuntu, because then we just know which kernel we're using

> I'm not too sure that system paths like this belong in Nixpkgs. We don't seem to make any accommodations for non-NixOS x86_64 distributions, after all

This accommodates for a specific device even, and it kind of makes sense because the package (cuda_compat) is also specific to these devices.

> We don't seem to make any accommodations for non-NixOS x86_64 distributions, after all

In a way we do, we allow LD_LIBRARY_PATH. In the future we might looking into even more tailored mechanisms (libc patches) to ease the use of Nixpks on FHS distributions

---

All of that said, the present PR is definitely not the way to go, because this approach is unmaintainable. I just wanted to show that this particular hack does work (at the moment).
