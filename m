From: "dtomvan" <dtomvan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] vintagestory: 1.20.11 -> 1.20.12, improve perf, add dtomvan as maintainer
Date: Sun, 22 Jun 2025 01:01:41 +0000
Message-ID: <414847.c2993851063@nixpkgs.nixlore.dev>
In-Reply-To: <414847@nixpkgs.nixlore.dev>
References: <414847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414847#issuecomment-2993851063
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well... most of them are a case of https://github.com/NixOS/nixpkgs/issues/387072, but I'll try my best to explain my remaining commits with some sources/examples. Here goes:

- Overall, there's https://nix.dev/guides/best-practices.html and https://github.com/NixOS/nixpkgs/issues/387072#issuecomment-2712897071
- `use finalAttrs`: committed frequently (in my local checkout of nixpkgs right now 53/10000 most recent commits are one of these) and frequently referenced by [contributing docs](https://github.com/NixOS/nixpkgs/tree/master/doc/languages-frameworks), has to do with readability, since with `finalAttrs` you always know for sure when the derivation is recurring on itself or not. Also a [tiny chapter in the manual](https://nixos.org/manual/nixpkgs/unstable/#mkderivation-recursive-attributes) but you're definitely forgiven for not noticing that 😅 
- `use lib.getExe for makeWrapper`: `lib.getExe` is a convenience function to automagically grab the correct binary from a certain package (https://noogle.dev/f/lib/getExe). Also, adding `dotnet-runtime_7` to the `buildInputs` is just plain incorrect here.
- `fetchurl -> fetchzip`: `fetchzip` unpacks the archive to the nix store, whereas with `fetchurl` you just get the plain file (in this case a `.tar.gz` file). This is better to prevent unnecessarily causing a lot of disk writes on rebuilds etc. It might become clear when you inspect the output of `nix-build -A vintagestory.src -o /tmp/a` on my branch and `nix build nixpkgs#vintagestory.src -o /tmp/b` to try the old way. Also note the log: my version has an extra `unpacking source archive /build/vs_client_linux-x64_1.20.12.tar.gz` line in there, because it's extracting it immediately. See [nix.dev](https://nix.dev/tutorials/packaging-existing-software.html#a-package-function) and [the manual](https://nixos.org/manual/nixpkgs/stable/#sec-pkgs-fetchers-fetchzip).
- `factor out wrapperFlags`: [DRY](https://en.wikipedia.org/wiki/Don%27t_repeat_yourself), since those arguments are doubled up in the file. Also I initially wanted to add a [`libstrangle`](https://search.nixos.org/packages?channel=unstable&show=libstrangle) wrapper, duplicating code once again. Didn't work out, but since I was refactoring the file thoroughly I figured "might as well"...
- `remove scripts that should not get invoked on NixOS`: those scripts don't reside inside of `$out/bin`, so they are normally not even runnable. But on NixOS those scripts would probably not even work, and a user should use `$out/bin/vintagestory` and `$out/bin/vintagestory-server` anyways. If you want more customization, you should use a NixOS module, hence the other PR.
- `explicitly set runtimeLibs under env`: when you set basically any attribute in a derivation, it would be set as a bash environment variable. Most of them have a special meaning to Nix, like `src` and `phases`. But in the case of `runtimeLibs`, this is something we (as `vintagestory` package maintainers) have invented. Hence it should be put explicitly under `env` so it is clear that it doesn't have any special meaning during the build. Only place I can find explicit documentation about this is [for go](https://github.com/NixOS/nixpkgs/blob/ba476a871a35075644c3340b3651101ddf77ee0d/doc/languages-frameworks/go.section.md?plain=1#L247), but this applies for anything that uses `mkDerivation`.

Any of these I'd be happy to remove in order to make the review process easier. At least there you go as for my explanations/documentation. I also think these kinds of things aren't really documented well. Hope this helps.
