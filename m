From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 24 Jan 2025 07:53:52 +0000
Message-ID: <369283.rc1928278190@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1917799380@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1917799380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1928278190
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

Alright, now they are all in defined in the same attribution set
