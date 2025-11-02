From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ociTools: rework OCI image building
Date: Sun, 02 Nov 2025 18:49:53 +0000
Message-ID: <390624.rc2484952898@nixpkgs.nixlore.dev>
In-Reply-To: <390624.rc1999773588@nixpkgs.nixlore.dev>
References: <390624@nixpkgs.nixlore.dev> <390624.rc1999773588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390624#discussion_r2484952898
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/oci/default.nix b/pkgs/build-support/oci/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +      be the output of a `dockerTools.buildImage` call.
> +    - `name` (string): The name of the resulting OCI image. If not provided, the name of the
> +      Docker-style tarball will be used (with the `.tar.gz` suffix removed).
> +    - `outputFormat` (string): The format of the resulting OCI image. Must be one of:
> +      - `directory`: The output will be an OCI directory.
> +      - `tarball`: The output will be a tarball of an OCI directory.
> +  */
> +  toOCIImage =

Here's an example in the Nixpkgs manual illustrating the restructure:
https://nixos.org/manual/nixpkgs/stable/#ex-build-helpers-extendMkDerivation

TL;DR,

We go from:

```nix
{
  lib,
  stdenv,
}:
args:
stdenv.mkDerivation (finalAttrs: removeAttrs args [ ... ] // {
  ...
})
```
to
```nix
{
  lib,
  stdenv,
}:
lib.extendMkDerivation {
  constructDrv = stdenv.mkDerivation;
  excludeDrvArgNames = [ ... ];
  extendDrvArgs =
    finalAttrs:
    args:
    {
      ...
    };
}
```

As `toOCIImage` doesn't have an ellipsis in its `args` set pattern, we can add `inheritFunctionArgs = false;`. Hope one day we have the Nix laguage builtin to automate this.
