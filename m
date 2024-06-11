From: "Janrupf" <Janrupf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hashcat with CUDA is broken
Date: Tue, 11 Jun 2024 22:08:56 +0000
Message-ID: <310234.c2161684230@nixpkgs.nixlore.dev>
In-Reply-To: <310234@nixpkgs.nixlore.dev>
References: <310234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/310234#issuecomment-2161684230
X-GitHub-Login: Janrupf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nope, that doesn't fix the issue - but almost. Changing the order in which the paths are added does actually fix the issue, so this works:
```nix
ib.optionals cudaSupport [
  "/run/opengl-driver/lib" # Note that this needs to be first
  "${cudaPackages.cudatoolkit}/lib"
]);
```

(also yes, GPU drivers are set up correctly and working as intended, including CUDA)

When looking at the duplicated files in both directories, the issue seems to stem from the fact that the way the library path is set up.

```shell
$ for f in $(ls "$(NIXPKGS_ALLOW_UNFREE=1 nix eval --impure --raw nixpkgs#cudatoolkit)/lib"); do if [[ -f "/run/opengl-driver/lib/$f" ]]; then echo "Duplicated: $f"; fi; done
Duplicated: libcuda.so
Duplicated: libcuda.so.1
```

I guess if it loads `libcuda.so` from the `nixpkgs#cudatoolkit` path then it finds the stub driver, but if it loads from `/run/opengl-driver/lib` it obviously finds and loads the currently running driver.
