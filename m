From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Wed, 12 Jun 2024 19:44:26 +0000
Message-ID: <318872.rc1636993041@nixpkgs.nixlore.dev>
In-Reply-To: <318872.rc1635842160@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev> <318872.rc1635842160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#discussion_r1636993041
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/trivial-builders/default.nix b/pkgs/build-support/trivial-builders/default.nix
> @@ -127,7 +127,14 @@ rec {
> [...]
>    # or https://nixos.org/manual/nixpkgs/unstable/#trivial-builder-text-writing
> -  writeText = name: text: writeTextFile { inherit name text; };
> +  writeText = name: text: writeTextFile {
> +    inherit name text;
> +    derivationArgs = rec {
> +      outputHashAlgo = "sha256";
> +      outputHashMode = "flat";
> +      outputHash = builtins.hashString outputHashAlgo (builtins.toString text);

Cool, I didn't realize FODs could be used this way.

> Obviously this is just based off of eye-balling build outputs, nothing scientific. Is there a way to just "try" a full hydra rebuild and compare numbers?

I tried something like this:

```console
❯ nix-build --dry-run -E 'let pkgs = import ./. { overlays = [ (final: prev: { gnutar = prev.gnutar.overrideAttrs { name = "foobar"; }; }) ]; }; in pkgs.mpv'
these 1554 derivations will be built
...
these 758 paths will be fetched (2908.90 MiB download, 9389.42 MiB unpacked):
...
```

But got the same numbers before and after the change. Maybe there are better examples other than `pkgs.mpv`.
