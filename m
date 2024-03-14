From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-ge-bin: init at init at 9-1
Date: Thu, 14 Mar 2024 04:30:32 +0000
Message-ID: <295785.rc1524227440@nixpkgs.nixlore.dev>
In-Reply-To: <295785.patch.47aabc3e4bb1@nixpkgs.nixlore.dev>
References: <295785@nixpkgs.nixlore.dev> <295785.patch.47aabc3e4bb1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295785#discussion_r1524227440
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-ge-bin/package.nix b/pkgs/by-name/pr/proton-ge-bin/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  buildCommand = ''
> +    runHook preBuild
> +    mkdir -p $out/{bin,opt}
> +    tar -C $out/opt --strip=1 -x -f $src
> +    ln -s $out/opt/toolmanifest.vdf $out/bin/toolmanifest.vdf
> +    install -Dm644 $out/opt/compatibilitytool.vdf $out/bin/compatibilitytool.vdf
> +    substituteInPlace $out/bin/compatibilitytool.vdf \
> +      --replace-fail '"install_path" "."' '"install_path" "${placeholder "out"}/opt"'

(Continuation of https://github.com/NixOS/nixpkgs/pull/294532#discussion_r1523656697)

> When not using `makeBinPath` we either can drop the whole package content at `$out`, or drop it at `$out/{something}` like suggested. It would be just needed then that `compatibilitytool.vdf` and `toolmanifest.vdf` are set correctly.

That'd seem like the most sensible to me. In a separate output of course.

> So by using `makeBinPath` we need at least
> 
> ```
> result/
> └── bin
>      └── compatibilitytool.vdf
> ```

If makeBinPath is the only reason for doing this, then let's do away with it. These are not binary executables, so they have no business being in `bin/`.

> I am personally up here for any change, dropping everything just in `$out` might be the easiest but was kind of declined on the other PR by [#189398 (comment)](https://github.com/NixOS/nixpkgs/pull/189398#discussion_r962180579)

I'm not entirely sure what they're trying to say there (cc @firestack) but I think they mean that dumping the package into the output would result in a "package" that doesn't conform to our standards where each package internally mimics FHS-isms (i.e. `bin/` `share/`) but rather dumps everything at the top-level. Including it in a mkEnv would likely produce weird results.

I share that concern and consider it a blocker. We will not have top-level pkgs with weird directory structures.

I see two ways of addressing it:

1. Use the `out` output but place the compat tool's contents in `share/steam/compatibilitytools.d/$name/`. This conforms to the FHS-isms and is compatible with mkEnv and the like. We could even have a global compatibility tool dir by doing this but I fail to see the use-case for that as it only concerns Steam.
2. Dump the contents at the top-level of a separate `compatibilitytool` output. We could symlink that to `$out/share/steam/compatibilitytools.d/$name/` too now that I think about it.

I am partial to 2. because of its simplicity, idiomacy and flexibility. It also allows for sanity checks in extraCompatPackages as we could define that all drvs passed to it must have a `compatibilitytool` output. I wouldn't be opposed to 1. but at this point I think 2. has quite a few more merits.
