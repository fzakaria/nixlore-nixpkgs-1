From: "mara004" <mara004@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doctr: init at 0.7.0. Also dependencies mplcursors and pypdfium2
Date: Sun, 12 Nov 2023 17:01:39 +0000
Message-ID: <265735.rc1390446796@nixpkgs.nixlore.dev>
In-Reply-To: <265735.rc1390301659@nixpkgs.nixlore.dev>
References: <265735@nixpkgs.nixlore.dev> <265735.rc1390301659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265735#discussion_r1390446796
X-GitHub-Login: mara004
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pypdfium2/bin.nix b/pkgs/development/python-modules/pypdfium2/bin.nix
> @@ -0,0 +1,152 @@
> [...]
> +  # https://github.com/pypdfium2-team/pypdfium2/tree/30c60af438b7cd90e22d42dd2ba5bffdeb568c42#install-source-caller
> +  # with the addition of `--compile-libdirs`, which fixes `ctypesgen` warning:
> +  #     WARNING: Could not load library 'pdfium'. Okay, I'll try to load it at runtime instead.
> +  preConfigure = ''
> +    "${ctypesgen_pypdfium_fork}/bin/ctypesgen" \
> +      --library pdfium \
> +      --compile-libdirs "${pdfium-bin}/lib" \
> +      --runtime-libdirs "${pdfium-bin}/lib" \

Yes, `system` is the correct one here. The latter meaning "in a system directory" is right - for the purposes of library loading, it doesn't matter who built the binary. Explicit platforms like `linux_x64` imply bundling into pypdfium2's source tree, as the assertion hints. With `prepared!`, the target value is basically only used for the file inclusion mask.

Since I'm not accustomed to the recipe format, I just wasn't sure about the scope of `${pdfium-bin}` (temporary to setup, or part of the install), and therefore not sure what you were trying to achieve.
But this clarifies `${pdfium-bin}` is part of the install, and you're wanting to load that at runtime, so no need to bundle an unused binary.

`--compile-libdirs` is used by ctypesgen to load the library at setup/bindings creation time to verify symbol presence, and does not impact install time library loading, which is controlled by `--runtime-libdirs` instead.
I believe you can also use `--universal-libdirs` if both match, but I haven't actually tested this yet.

And confusing though it may sound, you might want to add `--no-system-libsearch` to disable the `ctypes.util.find_library()` fallback, since you are passing the runtime libdir explicitly.
(Maybe the flag should be renamed to `--no-ctypes-libsearch` or something to better reflect its meaning.)

Or if the library were contained in a "standard system location" as recognized by ctypes (e.g. `/usr/lib`), you could alternatively omit the explicit `--runtime-libdirs` and rely on ctypes to find it, but as NixOS library locations look quite different than on other distros, I don't think that would work, unless NixOS spoofs a different system layout (similar to conda), sets `$LD_LIBRARY_PATH` or something.

Note, if the binary is contained in a caller-given runtime libdir, pypdfium2 will of course depend on the continued presence of that dir, and load the library from there.
So if pdfium is updated and the directory's hash changes, you also have to rebuild pypdfium2 to link against the newer version of pdfium. Actually this is good because it enforces ABI safety.
