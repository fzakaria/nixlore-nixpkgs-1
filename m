From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] new package: Sui mainnet 1.46.3 to close #303467
Date: Mon, 21 Apr 2025 19:53:18 +0000
Message-ID: <400417.rc2052921848@nixpkgs.nixlore.dev>
In-Reply-To: <400417.patch.36d605e6d357@nixpkgs.nixlore.dev>
References: <400417@nixpkgs.nixlore.dev> <400417.patch.36d605e6d357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400417#discussion_r2052921848
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sui/package.nix b/pkgs/by-name/su/sui/package.nix
> @@ -0,0 +1,63 @@
> [...]
> +    # builder function
> +    {
> +      type ? "mainnet",
> +      version_number,
> +      arch,
> +      vhash,
> +    }:
> +    stdenv.mkDerivation rec {

could you also add a new line on blocks that are different?
i.e
```nix
{
  lib,
  system ? builtins.currentSystem,
  stdenv,
  fetchurl,
  autoPatchelfHook,
  gccForLibs,
}:

let
  arch =
    if "${system}" == "aarch64-linux" then
      "aarch64"
    else if "${system}" == "x86_64-linux" then
      "x86_64"
    else
      throw "using unsupported system";

  mk_release =
    # builder function
    {
      type ? "mainnet",
      version_number,
      arch,
      vhash,
    }:

    stdenv.mkDerivation rec {
```
