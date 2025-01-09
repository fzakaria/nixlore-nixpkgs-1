From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opam: fix opam sandboxing on nixos
Date: Thu, 09 Jan 2025 23:10:43 +0000
Message-ID: <363770.rc1909571844@nixpkgs.nixlore.dev>
In-Reply-To: <363770.patch.5a51e70e7545@nixpkgs.nixlore.dev>
References: <363770@nixpkgs.nixlore.dev> <363770.patch.5a51e70e7545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363770#discussion_r1909571844
X-GitHub-Login: GaetanLepage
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

```suggestion
stdenv.mkDerivation (finalAttrs: {
```
The `finalAttrs` pattern is preferable over `rec`.

Also, why is the version hardcoded in the URL ?
Please, change it to `https://github.com/ocaml/opam/releases/download/${finalAttrs.version}/opam-full-${finalAttrs.version}.tar.gz`.
And on this note, why aren't we building it from the refular `fetchFromGitHub` source ?
