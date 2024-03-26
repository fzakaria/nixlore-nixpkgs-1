From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Avoid top-level `with ...;` in the OCaml packages in `pkgs/development/`
Date: Tue, 26 Mar 2024 14:59:40 +0000
Message-ID: <299056.rc1539430456@nixpkgs.nixlore.dev>
In-Reply-To: <299056.rc1538880004@nixpkgs.nixlore.dev>
References: <299056@nixpkgs.nixlore.dev> <299056.rc1538880004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299056#discussion_r1539430456
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/headache/default.nix b/pkgs/development/tools/headache/default.nix
> @@ -1,6 +1,9 @@
>  { lib, fetchFromGitHub, nix-update-script, ocamlPackages }:
>  
> -with ocamlPackages;
> +let
> +  inherit (lib) licenses maintainers;

I've reverted any changes having to do with `lib`.
