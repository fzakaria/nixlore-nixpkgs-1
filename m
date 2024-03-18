From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.nsight_systems: fix crash
Date: Mon, 18 Mar 2024 16:12:04 +0000
Message-ID: <291471.rc1528856709@nixpkgs.nixlore.dev>
In-Reply-To: <291471.patch.24d39d22f6cc@nixpkgs.nixlore.dev>
References: <291471@nixpkgs.nixlore.dev> <291471.patch.24d39d22f6cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291471#discussion_r1528856709
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -220,27 +220,29 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
> [...]
> +      qt6Packages = final.pkgs.qt6Packages;
>      in
>      {
>        # An ad hoc replacement for
>        # https://github.com/ConnorBaker/cuda-redist-find-features/issues/11
>        env.rmPatterns = toString [
> -        "nsight-systems/*/*/libQt*"
> +        "nsight-systems/*/*/libQt6*"

Are there any other matches to `libQt*` than `libQt6*`? If any, why would we not remove them?
