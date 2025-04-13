From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pulumiPackages: update
Date: Sun, 13 Apr 2025 08:31:20 +0000
Message-ID: <394166.c2799859079@nixpkgs.nixlore.dev>
In-Reply-To: <394166@nixpkgs.nixlore.dev>
References: <394166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394166#issuecomment-2799859079
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, I am missing the motivation for removing mkPulumiPackage in the first place. Why's that?
> For example, those two are independent changes already […]

Unfortunately, they are not, because `mkPulumiPackage` uses an old build process. For example, modern Pulumi packages use the `pulumi package gen-sdk` command to generate SDKs, while older packages implement an internal codegen tool for that. Some packages use a mix of those methods (e.g. pulumi-azure-native). Other packages (e.g. pulumi-aws-native) do not have the [`go generate` target that `mkPulumiPackage` attempts to run](https://github.com/NixOS/nixpkgs/blob/f1fcf6b13adc5e12bc04af033a6309f5fb61eee4/pkgs/by-name/pu/pulumi/extra/mk-pulumi-package.nix#L177).

In addition to that, `mkPulumiPackage` suffers from taking on too much responsibility. It wraps fetching source from GitHub (only), building multiple Go packages (with broken cross-compilation), building Python packages (using the default `python3Packages` package set, so it likely doesn’t work with different Python versions), and assembling it all together.

This is just too much to maintain all those special cases in `mkPulumiPackage`.

Note that it was never part of the public interface (i.e. it was defined as a local `let` binding, and later as an `extra` argument of `makeScopeWithSplicing'`), so we can safely remove it without breaking backwards compatibility as it’s impossible for external packages to use it without `callPackage` on a file path (that has already changed after a move to pkgs/by-name).

> And then another update script

This is for `pulumi-aws-native` and is using update script combinators to run a script after `nix-update-script` that extracts [.docs.version](https://github.com/pulumi/pulumi-aws-native/blob/513edffc1dde6ef1fa3d8a6efcb8c8405ecfa587/.docs.version) contents from the update source and prefetches AWS CloudFormation documentation (that is then used for codegen). I don’t think it’s possible to achieve this with an existing general-purpose update script (without IFD to read from `"${src}/.docs.version"`, or e.g. implementing `urlFile` for `fetchurl`).

https://github.com/NixOS/nixpkgs/blob/518ad65aa2eea6d72aca8f2db7118cdb984a136f/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix#L35-L36

https://github.com/NixOS/nixpkgs/blob/518ad65aa2eea6d72aca8f2db7118cdb984a136f/pkgs/by-name/pu/pulumi/plugins/pulumi-aws-native/package.nix#L114-L117
