From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Sun, 12 Jan 2025 19:54:46 +0000
Message-ID: <369283.rc1912525218@nixpkgs.nixlore.dev>
In-Reply-To: <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.patch.5e43ed5495ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1912525218
X-GitHub-Login: drupol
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

What if that key doesn't exist in the file?
