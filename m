From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stellarium: add passthru.updateScript
Date: Sun, 27 Oct 2024 15:57:08 +0000
Message-ID: <346147.rc1818130025@nixpkgs.nixlore.dev>
In-Reply-To: <346147.patch.e7be25251399@nixpkgs.nixlore.dev>
References: <346147@nixpkgs.nixlore.dev> <346147.patch.e7be25251399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346147#discussion_r1818130025
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/stellarium/default.nix b/pkgs/applications/science/astronomy/stellarium/default.nix
> @@ -95,16 +96,19 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +        # error if it can't write some configuration files.
> +        tmpdir=$(mktemp -d)
>  
> -      # stellarium can't be run in headless mode, therefore we need xvfb-run.
> -      HOME="$tmpdir" ${xvfb-run}/bin/xvfb-run stellarium --version
> -    '';
> +        # stellarium can't be run in headless mode, therefore we need xvfb-run.
> +        HOME="$tmpdir" ${xvfb-run}/bin/xvfb-run stellarium --version

```suggestion
        HOME="$tmpdir" ${lib.getExe xvfb-run} stellarium --version
```
Would be nice to do while we're here.
