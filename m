From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 17 Jan 2025 03:36:51 +0000
Message-ID: <369283.rc1919506977@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1917799380@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1917799380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1919506977
X-GitHub-Login: cherrypiejam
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

> Could we move "$outDir" somewhere more conforming, such as `lib/typst-packages/<name>`?

Done

> Do you plan to provide all the versions for each package? The maintenance overhead would be significant unless the majority of work is done programmatically, e.g., having a way to bring the whole Typst universe into `typstPackages`, etc.

Yes, the plan is to rely on the metadata provided by the Typst universe repo to find the actual repo of each Typst package. This is because the Typst universe is one big repo. It makes more sense for each package to fetch source only for themselves. The tricky part is that, the URL for each individual repo is optional, meaning that it is possible that there exists such a package in the Typst universe that cannot be fetched from elsewhere. Also, the revision isn't included in the metadata, and the source isn't necessary directly usable in the original repo. Depending on each specific package, some will need a bit manual adjustment. I agree with a central single typstPackage set, so I'll draft a script soon and include in this PR
