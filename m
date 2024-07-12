From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_ocamlPackages.zarith:_1.13_=E2=86=92_1.14?=
Date: Fri, 12 Jul 2024 06:47:21 +0000
Message-ID: <326488.rc1675396106@nixpkgs.nixlore.dev>
In-Reply-To: <326488.patch.563a6f804fbc@nixpkgs.nixlore.dev>
References: <326488@nixpkgs.nixlore.dev> <326488.patch.563a6f804fbc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326488#discussion_r1675396106
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9529,7 +9529,9 @@ with pkgs;
>    last-resort = callPackage ../data/fonts/last-resort { };
>  
>    ligo =
> -    let ocaml_p = ocaml-ng.ocamlPackages_4_14; in
> +    let ocaml_p = ocaml-ng.ocamlPackages_4_14.overrideScope (self: super: {
> +      zarith = super.zarith.override { version = "1.13"; };

This is sad, but Tezos vendors the `.mli` for zarith which makes it very hard to upgrade.
