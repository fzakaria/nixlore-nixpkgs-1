From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Thu, 16 Jan 2025 06:09:48 +0000
Message-ID: <369283.rc1917799380@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1917799380
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  // (with attrs; {
> +    name = "typst-package-${pname}-${version}";
> +
> +    nativeBuildInputs = nativeBuildInputs ++ lib.singleton yq-go;
> +
> +    installPhase =
> +      let
> +        outDir = "$out/${pname}/${version}";

Could we move "$outDir" somewhere more conforming, such as `lib/typst-packages/<name>`?

Do you plan to provide all the versions for each package? The maintenance overhead would be significant unless the majority of work is done programmatically, e.g., having a way to bring the whole Typst universe into `typstPackages`, etc.

(In such a scenario, I support gathering those packages in a central `typstPackages` set instead of scattering them around as I previously suggested in https://github.com/NixOS/nixpkgs/pull/369283/files#r1917771353)
