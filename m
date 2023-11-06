From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nwjs: 0.54.1 -> 0.82.0
Date: Mon, 06 Nov 2023 19:54:23 +0000
Message-ID: <262424.rc1383898976@nixpkgs.nixlore.dev>
In-Reply-To: <262424.rc1383852951@nixpkgs.nixlore.dev>
References: <262424@nixpkgs.nixlore.dev> <262424.rc1383852951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262424#discussion_r1383898976
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
> @@ -1,98 +1,134 @@
> [...]
> +      }."${flavor + bits}";
> +    };
>  
> -  # we have runtime deps like sqlite3 that should remain
> -  dontPatchELF = true;
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +  buildInputs = [ nwEnv ];
> +  runtimeDependencies = [ nwEnv stdenv.cc.libc stdenv.cc.cc ];

so what i think i did was add nwEnv to the buildInputs and maybe the stdenv stuff to runtimeDependencies then removed the bash for loop and calls to patchelf, as they were mostly overwritten by the use of autopatchelfhook. eg: rpaths that patchelf added were later removed which i noticed via running `patchelf --print-rpath shared_obj`.

what made my change work was adding nwEnv to buildInputs, as that propagated the nwEnv rpath into `libnw.so` -- which i think does the dlopens of stuff in nwEnv (sqlite, etc).

the runtimeDependencies only made the ldd output of `nw` look nice, but the initial calls to dlopen happen in `libnw.so` (nw might call dlopen too but i did not encounter it).

the testing i did was just to either run ldd (from plain ubuntu) on the various shared objects and make sure that the libs point to things in /nix/store and run patchelf --print-rpath foo.so on the various shared objects to make sure the rpaths looked ok.

with this change i suggested you can see that the rpath makes it into all shared objects. eg:
```bash
for so in result/share/nwjs/lib/*.so; do patchelf --print-rpath $so; done
```
will show the rpaths for the shared objects. before our changes, it should have the rpath of nwEnv and friends in all shared objects. after our changes, the rpaths shrunk because runtimeDependencies doesn't apply to these shared objects. finally, after my suggested change the rpaths look like they did before the changes.

hope this makes some sense. apologies for not noticing earlier.

edit: my PR https://github.com/MikaelFangel/nixpkgs-upstream/pull/1/files
