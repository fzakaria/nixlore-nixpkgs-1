From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dub-to-nix,buildDubPackage: allow git-type dependencies
Date: Fri, 03 May 2024 09:04:15 +0000
Message-ID: <305582.rc1588937722@nixpkgs.nixlore.dev>
In-Reply-To: <305582.patch.eaab3424803f@nixpkgs.nixlore.dev>
References: <305582@nixpkgs.nixlore.dev> <305582.patch.eaab3424803f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305582#discussion_r1588937722
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dlang/builddubpackage/default.nix b/pkgs/build-support/dlang/builddubpackage/default.nix
> @@ -79,12 +96,18 @@ stdenv.mkDerivation (
> [...]
>            dub fetch ${dep.pname}@${dep.version} --cache=user --skip-registry=standard --registry=file://${dubRegistryBase}/${dep.pname}
> -        '') lockedDeps}
> +        '') dubDeps}
> +
> +        # register git dependencies
> +        ${lib.concatMapStringsSep "\n" (dep: ''
> +          mkdir -p "$DUB_HOME/packages/${dep.pname}/${dep.version}"
> +          cp -r --no-preserve=all ${dep.src} "$DUB_HOME/packages/${dep.pname}/${dep.version}/${dep.pname}"

Small optimisation: Perhaps symlinks could be used rather than copying?
