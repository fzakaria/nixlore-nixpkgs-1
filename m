From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darwin: installBinaryPackage init and refactoring of darwin apps
Date: Thu, 28 Mar 2024 01:16:31 +0000
Message-ID: <293498.rc1542199929@nixpkgs.nixlore.dev>
In-Reply-To: <293498.rc1531420110@nixpkgs.nixlore.dev>
References: <293498@nixpkgs.nixlore.dev> <293498.rc1531420110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1542199929
X-GitHub-Login: afh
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

Thanks for this, @ShamrockLee, I've included your suggestion locally, but need to refactor the treewide changes before pushing an update on this.
Also I'd like wait until `sourceRoot` conversation (see [below](https://github.com/NixOS/nixpkgs/pull/293498#discussion_r1531438958)) provides guidance on a more acceptable solution.
