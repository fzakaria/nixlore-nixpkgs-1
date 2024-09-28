From: "SigmaSquadron" <SigmaSquadron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.xen: init at 4.19.0
Date: Sat, 28 Sep 2024 20:11:27 +0000
Message-ID: <345171.rc1779748317@nixpkgs.nixlore.dev>
In-Reply-To: <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
References: <345171@nixpkgs.nixlore.dev> <345171.patch.26fb54e2e536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345171#discussion_r1779748317
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/xen/generic/default.nix b/pkgs/applications/virtualization/xen/generic/default.nix
> @@ -323,6 +323,7 @@ stdenv.mkDerivation (finalAttrs: {
>      "doc" # The full Xen documentation in HTML format.
>      "dev" # Development headers.
>      "boot" # xen.gz kernel, policy file if Flask is enabled, xen.efi if EFI is enabled.
> +    # TODO: Python package to be in separate output/package.

What exactly should the python output have? Since we already have a custom `installPhase`, just copying the python stuff to `$python` shouldn't be difficult. I'm not exactly sure what `python3Packages.xen` produces that `xen` doesn't.
