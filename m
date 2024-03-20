From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Wed, 20 Mar 2024 01:28:12 +0000
Message-ID: <293498.rc1531420110@nixpkgs.nixlore.dev>
In-Reply-To: <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.patch.e47abdbbf6ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1531420110
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/install-binary-package/default.nix b/pkgs/os-specific/darwin/install-binary-package/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +
> +let
> +  unpackDmgPkg = makeSetupHook {
> +    name = "unpack-dmg-pkg";
> +    propagatedBuildInputs = [ _7zz libarchive ];
> +  } ./unpack-dmg-pkg.sh;
> +in
> +stdenvNoCC.mkDerivation (args // {

```suggestion
let
  unpackDmgPkg = makeSetupHook {
    name = "unpack-dmg-pkg";
    propagatedBuildInputs = [ _7zz libarchive ];
  } ./unpack-dmg-pkg.sh;
in
fpArgs:
(stdenvNoCC.mkDerivation fpArgs).overrideAttrs (finalAttrs:

{ appName ? "."
, nativeBuildInputs ? []
, sourceRoot ? "."
, ...
}@args:

{
```
