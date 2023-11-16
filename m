From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use cuda_compat drivers when available
Date: Thu, 16 Nov 2023 00:50:09 +0000
Message-ID: <267247.c1813531568@nixpkgs.nixlore.dev>
In-Reply-To: <267247@nixpkgs.nixlore.dev>
References: <267247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267247#issuecomment-1813531568
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> how is the openGL driver different from cuda_compat?

Indeed, they are similar, which is why normally we deploy both impurely. The exact restrictions that OpenGL/libgbm imposes are different.

The `cuda_compat` package only ships `libcuda.so`, and ships it as a normal library. For this reason, we want to link it as a normal library (by putting it in `buildInputs` and letting the build systems discover it, and letting Nix record its exact location in the DT_RUNPATHs). That's why we also want to disable all of the ugly hacks we use to delay its linkage on other systems, where we had to link it impurely.

There will be a few programs that use `dlopen()`, we'll have to find those manually and patchelf them

>  I believe we can't remove the whole addOpenGLRuntimeHook

Yes, it does seem like we have to deploy `libnvrm*` impurely after all.

As suggested before, I would try reverting the `addOpenGLRunpath` commit, putting `cuda_compat` in `setupCudaHook`'s `propagatedBuildInputs` instead, and seeing what works and what doesn't
