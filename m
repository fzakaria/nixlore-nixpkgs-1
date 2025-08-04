From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.logs: 0.8.0 -> 0.9.0
Date: Mon, 04 Aug 2025 09:03:47 +0000
Message-ID: <424216.rc2250869739@nixpkgs.nixlore.dev>
In-Reply-To: <424216.patch.f9a7665ebb2f@nixpkgs.nixlore.dev>
References: <424216@nixpkgs.nixlore.dev> <424216.patch.f9a7665ebb2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424216#discussion_r2250869739
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/logs/default.nix b/pkgs/development/ocaml-modules/logs/default.nix
> @@ -49,17 +49,17 @@ let
>    optional_buildInputs = map (d: d.pkg) (lib.filter (d: d.enabled) optional_deps);
>  in
>  
> -if lib.versionOlder ocaml.version "4.03" then
> +if lib.versionOlder ocaml.version "4.14" then

@toastal This seems to be correct. Upstream requires OCaml >= 4.14 now: https://github.com/dbuenzli/logs/blob/master/CHANGES.md#v090-2025-07-08-zagreb
