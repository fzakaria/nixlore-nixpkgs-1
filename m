From: "eilvelia" <eilvelia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: fix opam sandboxing on nixos
Date: Fri, 10 Jan 2025 01:25:18 +0000
Message-ID: <363770.rc1909646492@nixpkgs.nixlore.dev>
In-Reply-To: <363770.rc1909571844@nixpkgs.nixlore.dev>
References: <363770@nixpkgs.nixlore.dev> <363770.rc1909571844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363770#discussion_r1909646492
X-GitHub-Login: eilvelia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ocaml/opam/default.nix b/pkgs/development/tools/ocaml/opam/default.nix
> @@ -4,7 +4,7 @@
>  
>  assert lib.versionAtLeast ocaml.version "4.08.0";
>  
> -stdenv.mkDerivation {
> +stdenv.mkDerivation rec {

`opam-full-...tar.gz` contains the source code of all dependencies. Replacing it with fetchFromGithub isn't trivial and would be out of scope for this PR.
