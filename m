From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages: make getOutput work again (again)
Date: Tue, 02 Jul 2024 01:41:51 +0000
Message-ID: <323056.rc1661707836@nixpkgs.nixlore.dev>
In-Reply-To: <323056.rc1661620226@nixpkgs.nixlore.dev>
References: <323056@nixpkgs.nixlore.dev> <323056.rc1661620226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323056#discussion_r1661707836
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/generic-builders/manifest.nix b/pkgs/development/cuda-modules/generic-builders/manifest.nix
> @@ -290,42 +290,23 @@ backendStdenv.mkDerivation (finalAttrs: {
> [...]
> -    mkdir -p "$out"
> -    for output in $(getAllOutputNames); do
> -      if [[ "$output" != "out" ]]; then
> -        ${meta.getExe lndir} "''${!output}" "$out"
> -      fi
> -    done
> +    true
>    '';

Empty `postPatchelf` makes `postPhases` error out; no `postPatchelf` means regression for a consumer overriding `postPatchelf` but not re-setting `postPhases`
