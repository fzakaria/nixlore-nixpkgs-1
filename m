From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixVersions.nix_2_26: init at 2.26.1
Date: Tue, 18 Feb 2025 11:00:19 +0000
Message-ID: <375856.rc1959517259@nixpkgs.nixlore.dev>
In-Reply-To: <375856.rc1959434290@nixpkgs.nixlore.dev>
References: <375856@nixpkgs.nixlore.dev> <375856.rc1959434290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375856#discussion_r1959517259
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/2_26/dependencies.nix b/pkgs/tools/package-management/nix/2_26/dependencies.nix
> @@ -0,0 +1,182 @@
> [...]
> +  # The Nix flake uses fileset.toSource for this.
> +  filesetToSource = { root, fileset }: resolvePath root;
> +
> +  /**
> +    Given a set of layers, create a mkDerivation-like function
> +  */
> +  mkPackageBuilder =
> +    exts: userFn: stdenv.mkDerivation (lib.extends (lib.composeManyExtensions exts) userFn);


I was contemplating to insert a callback to allow overriding, somewhere near here, but got side tracked.
It should allow source overriding, or even overriding attributes in all component packages at once.


> general helper function

If you're suggesting to turn this into a general Nixpkgs utility, I'd prefer to switch to https://github.com/NixOS/nixpkgs/pull/296769 instead, because this solution still has issues like no package-local non-derivation variables, messy returned attrs. It'd also be nice to have a path towards multi-derivation package outputs, of which we have a messy implementation right now in `everything.nix`, which I think currently has an issue that could've been avoided, but not with `mkDerivation`.
