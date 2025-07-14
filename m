From: "aileot" <aileot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gibo: 1.0.6 -> 3.0.14
Date: Mon, 14 Jul 2025 15:26:18 +0000
Message-ID: <422670.rc2205213756@nixpkgs.nixlore.dev>
In-Reply-To: <422670.rc2205185806@nixpkgs.nixlore.dev>
References: <422670@nixpkgs.nixlore.dev> <422670.rc2205185806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422670#discussion_r2205213756
X-GitHub-Login: aileot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gibo/package.nix b/pkgs/by-name/gi/gibo/package.nix
> @@ -1,40 +1,52 @@
> [...]
> -    cp gibo $out/bin
> -    cp gibo-completion.bash $out/share/bash-completion/completions
> +  vendorHash = "sha256-pD+7yvBydg1+BQFP0G8rRYTCO//Wg/6pzY19DLs42Gk=";
> +
> +  ldflags = [
> +    "-s"
> +    "-w"
> +    "-X github.com/simonwhitaker/gibo/cmd.version=v${finalAttrs.version}"

`nix run nixpkgs#nixpkgs-review pr 422670` still failed locally, though `/nix/store/nn3x92hs1vx1344crivkgsdng1h57fyd-gibo-3.0.14/bin/gibo version` just returns `3.0.14`.
I'm not sure what's wrong.
```log
nix build --file /nix/store/jag8512m0hv88qlz6ymqwg6jl3b11j2a-nixpkgs-review-3.4.0/lib/python3.12/site-packages/nixpkgs_review/nix/review-shell.nix --nix-path 'nixpkgs=/home/aileot/.cache/nixpkgs-review/pr-422670-4/nixpkgs nixpkgs-overlays=/tmp/tmp0okiigx4' --extra-experimental-features 'nix-command no-url-literals' --no-link --keep-going --no-allow-import-from-derivation --option build-use-sandbox relaxed --argstr local-system x86_64-linux --argstr nixpkgs-path /home/aileot/.cache/nixpkgs-review/pr-422670-4/nixpkgs --argstr nixpkgs-config-path /tmp/tmpq4mgofl8.nix --argstr attrs-path /home/aileot/.cache/nixpkgs-review/pr-422670-4/attrs.nix
error: builder for '/nix/store/9jzbv03dsgxs1ddiwi2y4sq04bjvcz0a-gibo-3.0.14.drv' failed with exit code 2;
       last 24 log lines:
       > Using versionCheckHook
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/m6fhgqfsazmb8i25y2mm0z2505hwpglb-source
       > source root is source
       > Running phase: patchPhase
       > Running phase: updateAutotoolsGnuConfigScriptsPhase
       > Running phase: configurePhase
       > Running phase: buildPhase
       > Building subPackage .
       > Building subPackage ./cmd
       > Building subPackage ./utils
       > Running phase: checkPhase
       > ok   github.com/simonwhitaker/gibo/utils     0.003s
       > Running phase: installPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/nn3x92hs1vx1344crivkgsdng1h57fyd-gibo-3.0.14
       > shrinking /nix/store/nn3x92hs1vx1344crivkgsdng1h57fyd-gibo-3.0.14/bin/gibo
       > checking for references to /build/ in /nix/store/nn3x92hs1vx1344crivkgsdng1h57fyd-gibo-3.0.14...
       > patching script interpreter paths in /nix/store/nn3x92hs1vx1344crivkgsdng1h57fyd-gibo-3.0.14
       > stripping (with command strip and flags -S -p) in  /nix/store/nn3x92hs1vx1344crivkgsdng1h57fyd-gibo-3.0.14/bin
       > Running phase: installCheckPhase
       > Executing versionCheckPhase
       > Did not find version 3.0.14 in the output of the command /nix/store/nn3x92hs1vx1344crivkgsdng1h57fyd-gibo-3.0.14/bin/gibo version
       > 2025/07/14 15:23:11 gibo can't determine your user cache directory. Please file an issue at https://github.com/simonwhitaker/gibo/issues
       For full logs, run:
         nix-store -l /nix/store/9jzbv03dsgxs1ddiwi2y4sq04bjvcz0a-gibo-3.0.14.drv
error: 1 dependencies of derivation '/nix/store/b384bmj48znwjmf6hq5ndppfmxqhbcjh-review-shell.drv' failed to build
```

Sorry, I'm going to bed today.
