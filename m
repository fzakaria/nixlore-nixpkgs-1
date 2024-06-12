From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] trivial: make pkgs.writeText always fixed output
Date: Wed, 12 Jun 2024 13:43:10 +0000
Message-ID: <318872.rc1636491355@nixpkgs.nixlore.dev>
In-Reply-To: <318872.rc1635842160@nixpkgs.nixlore.dev>
References: <318872@nixpkgs.nixlore.dev> <318872.rc1635842160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318872#discussion_r1636491355
X-GitHub-Login: hraban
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

It should definitely go into staging thanks--updated.

@cdepillabout is correct about current (non-FOD) writeText causing plenty rebuilds. Example:
```
$ nix derivation show --impure --expr '(import <nixpkgs> { }).writeText "foo" "foobar"' | jq -r '.[].outputs.out.path'
/nix/store/5dhcq775sh527gbimwmj3hj5vz5ms23r-foo
$ nix derivation show --impure --expr '(import <nixpkgs> { overlays = [ (self: super: { gnutar = super.gnutar.overrideAttrs { name = "foobar"; }; })]; }).writeText "foo" "foobar"' | jq -r '.[].outputs.out.path'
/nix/store/a99fpgz0fnhxxyagflwajpjj9zmwwp09-foo
```
Yes the name change will trigger a rebuild (because the $out will change) but that's ok--this patch is more any of the *upstream* dependencies of writeText itself causing a rebuild. In the case of writeText this is pointless because we know the exact contents of the output in advance. On larger build farms this can cause an avalanche of rebuilds for no particular reason.

> If FODs are necessary to avoid rebuilds, it might be better to create a separate FOD variant. writeText is often used in NixOS and Home Manager modules. Converting all uses of writeText to FOD would require hashes to be specified everywhere throughout NixOS and Home Manager configuration.

@SuperSandro2000 already answered this, but this patch is a drop-in replacement for writeText, itself computing the hash from its own input. The text is known at runtime so you can just calculate the output hash during eval.

> But tbh, this should be a ca-derivativion 😂

I also thought about this, and am on the fence. I guess the trade-off is: doing FOD like this will increase all eval time, but is strictly more powerful for build farms who never even have to try rebuilding. Doing CA keeps eval time lower but does require that initial rebuild of only the text file itself every time something changes, just to realize that nothing has changed in the output.

Maybe something to measure?
