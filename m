From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc: revise Darwin SDK documentation
Date: Sun, 03 Nov 2024 17:30:08 +0000
Message-ID: <353439.rc1827028164@nixpkgs.nixlore.dev>
In-Reply-To: <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
References: <353439@nixpkgs.nixlore.dev> <353439.patch.b8b4cdc90390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353439#discussion_r1827028164
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/platform-notes.chapter.md b/doc/stdenv/platform-notes.chapter.md
> @@ -26,27 +27,24 @@ Some common issues when packaging software for Darwin:
> [...]
> +      # `-id <install_name>` takes the install name. The last parameter is the path to the library.
> +      ${stdenv.cc.targetPrefix}install_name_tool -id "$out/lib/libfoo.dylib" "$out/lib/libfoo.dylib"
> +    '';
>    }
>    ```
>  
> -- Some packages assume Xcode is available and use `xcrun` to resolve build tools like `clang`, etc. The Darwin stdenv includes `xcrun`, and it will return the path to any binary available in a build.
> +Even if libraries are linked using absolute paths and resolved via their install name correctly, tests in `checkPhase` can sometimes  fail to run binaries because they are linked against libraries that have not yet been installed. This can usually be solved by running the tests after the `installPhase` or by using `DYLD_LIBRARY_PATH` (see the *dyld(1)* man page for more on setting `DYLD_LIBRARY_PATH`).

nit: stray double space, `` {manpage}`dyld(1)` ``
