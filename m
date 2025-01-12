From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 12 Jan 2025 20:03:58 +0000
Message-ID: <369283.rc1912526817@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1912525218@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1912525218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1912526817
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,42 @@
> [...]
> +      let
> +        outDir = "$out/${pname}/${version}";
> +      in
> +      ''
> +        runHook preInstall
> +        mkdir -p ${outDir}
> +
> +        for excluded in $(yq '.package.exclude[]' typst.toml)

Then it does nothing --- treated as an empty array. However, I am expecting `typst.toml` to always exist, as this is part of the requirement of Typst packages
