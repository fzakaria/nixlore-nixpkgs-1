From: "three" <three@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hoarder: init at 0.21.0
Date: Sat, 18 Jan 2025 21:33:53 +0000
Message-ID: <374312.rc1921210464@nixpkgs.nixlore.dev>
In-Reply-To: <374312.patch.fa228b01a9df@nixpkgs.nixlore.dev>
References: <374312@nixpkgs.nixlore.dev> <374312.patch.fa228b01a9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374312#discussion_r1921210464
X-GitHub-Login: three
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hoarder/package.nix b/pkgs/by-name/ho/hoarder/package.nix
> @@ -0,0 +1,136 @@
> [...]
> +  writeShellScript,
> +  srcOnly,
> +  removeReferencesTo,
> +}:
> +let
> +  version = "0.21.0";
> +
> +  pnpm = callPackage ../../../development/tools/pnpm/generic.nix {

```
- pkgs/by-name/ho/hoarder: File package.nix at line 19 contains the path expression "../../../development/tools/pnpm/generic.nix" which may point outside the directory of that package.
  This is undesirable because it creates dependencies between internal paths, making it harder to reorganise Nixpkgs in the future.
  Alternatives include:
  - If you are creating a new version of a package with a common file between versions, consider following the recommendation in https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name#recommendation-for-new-packages-with-multiple-versions.
  - If the path being referenced could be considered a stable interface with multiple uses, consider exposing it via a `pkgs` attribute, then taking it as a attribute argument in package.nix.
  - If the path being referenced is internal and has multiple uses, consider passing the file as an explicit `callPackage` argument in `pkgs/top-level/all-packages.nix`.
  - If the path being referenced is internal and will need to be modified independently of the original, consider copying it into the pkgs/by-name/ho/hoarder directory.
```
