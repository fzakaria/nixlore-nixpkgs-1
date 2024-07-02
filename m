From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python311Packages.jaxlib: shouldn't force symlinkJoins into RUNPATH
Date: Tue, 02 Jul 2024 15:16:23 +0000
Message-ID: <323619.c2203500091@nixpkgs.nixlore.dev>
In-Reply-To: <323619@nixpkgs.nixlore.dev>
References: <323619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/323619#issuecomment-2203500091
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But doesn't that apply to any use of split cudaPackages? Why is symlinkJoin at fault?

So you're bulding an output, e.g. `torch`. The only way in which `torch` will retain a reference to an input from `cudaPackages` is usually through a DSO, e.g. `libcudart.so` or `libcublas.so` - because it links them via `DT_RUNPATH`. There's no reason for torch to "reference" any other piece of cuda. With the symlinkJoin, `licublas.so` and `libcublas.a` appear to live in the same directory, the same store path, because we'll reference the symlinks instead of their targets. With the current approach, `libcublas.so` is only visible from `licublas.lib` and `licublas.a` from `licublas.static`.

Similarly, the stub driver with the previous approach is visible from `cuda_cudart.out` (as a symlink) and from `cuda_cudart.stubs`. And we end up putting the one from `.out` into `LD_LIBRARY_PATH`, which takes priority of RUNPATH's `/run/opengl-driver/lib`. Now the stub library is only visible from `.stubs` (and from `${getLib cuda_cudart}/lib/stubs/libcuda.so`)



EDIT: oh I forgot which issue/PR I'm replying in; "now" referes to "after we've switched to `propagatedBuildInputs` instead of `symlinkJoin`"
