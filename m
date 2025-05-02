From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Ensure sudachi-rs patch is also applied when building sudachipy
Date: Fri, 02 May 2025 09:40:06 +0000
Message-ID: <390098.rc2071365090@nixpkgs.nixlore.dev>
In-Reply-To: <390098.patch.1b0d64b274b9@nixpkgs.nixlore.dev>
References: <390098@nixpkgs.nixlore.dev> <390098.patch.1b0d64b274b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390098#discussion_r2071365090
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/sudachipy/default.nix b/pkgs/development/python-modules/sudachipy/default.nix
> @@ -18,6 +18,8 @@ buildPythonPackage rec {
>    pname = "sudachipy";
>    inherit (sudachi-rs) src version;
>  
> +  patches = sudachi-rs.cargoPatches;
> +
>    cargoDeps = rustPlatform.fetchCargoVendor {
>      inherit src;
>      name = "${pname}-${version}";

I think patch needs to be applied to cargoDeps as well.

since cargoDeps sees old version then sudachipy requires newer (patched) version.

so it does not build.

```suggestion
  cargoDeps = rustPlatform.fetchCargoVendor {
    inherit src;
    name = "${pname}-${version}";
    patches = sudachi-rs.cargoPatches;
    hash = "sha256-NEWHASH";
```
