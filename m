From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srec: init at 0-unstable-2015-03-06
Date: Sat, 25 May 2024 18:29:26 +0000
Message-ID: <314652.rc1614799832@nixpkgs.nixlore.dev>
In-Reply-To: <314652.patch.5991489f9702@nixpkgs.nixlore.dev>
References: <314652@nixpkgs.nixlore.dev> <314652.patch.5991489f9702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314652#discussion_r1614799832
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sr/srec/package.nix b/pkgs/by-name/sr/srec/package.nix
> @@ -0,0 +1,30 @@
> +{ lib, clangStdenv, fetchFromGitHub }:
> +let
> +  name = "srec";
> +  version = "0-unstable-2015-03-06";
> +in
> +clangStdenv.mkDerivation {
> +
> +  inherit name version;

```suggestion
{
  lib,
  clangStdenv,
  fetchFromGitHub,
}:
let
  pname = "srec";
  version = "0-unstable-2015-03-06";
in
clangStdenv.mkDerivation {
  inherit pname version;
```
package names should be `pname` instead of `name`, also formatted as per RFC 0166.
