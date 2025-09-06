From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel, bazel_7: move to pkgs/by-name/ba/
Date: Sat, 06 Sep 2025 09:54:43 +0000
Message-ID: <375056.rc2326749027@nixpkgs.nixlore.dev>
In-Reply-To: <375056.patch.036ae348e331@nixpkgs.nixlore.dev>
References: <375056@nixpkgs.nixlore.dev> <375056.patch.036ae348e331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375056#discussion_r2326749027
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6552,7 +6552,7 @@ with pkgs;
>  
>    bazel = bazel_7;
>  
> -  bazel_7 = callPackage ../development/tools/build-managers/bazel/bazel_7 {
> +  bazel_7 = callPackage ../by-name/ba/bazel_7/package.nix {
>      inherit (darwin) sigtool;

This can also be moved in this PR if you also change the package.nix code to bring these into it. `bazel_self` in particular is `finalAttrs.finalPackage`. But I will merge this without it.
