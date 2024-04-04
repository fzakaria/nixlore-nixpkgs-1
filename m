From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] valeStyles: init
Date: Thu, 04 Apr 2024 06:22:49 +0000
Message-ID: <301204.rc1550994671@nixpkgs.nixlore.dev>
In-Reply-To: <301204.patch.c3be03ad44d9@nixpkgs.nixlore.dev>
References: <301204@nixpkgs.nixlore.dev> <301204.patch.c3be03ad44d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301204#discussion_r1550994671
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/vale/default.nix b/pkgs/tools/text/vale/default.nix
> @@ -26,6 +34,16 @@ buildGoModule rec {
>    # Tests require network access
>    doCheck = false;
>  
> +  passthru.withStyles = selector: symlinkJoin {

In the `postInstall` of vale, we are currently copying the styles from `/testdata` into a separate `data` output. The [README of that dir](https://github.com/errata-ai/vale/blob/v3/testdata/styles/README.md) says the styles are for testing only and should not be used. Now that we have the real styles packaged, should we just remove the `data` output?
