From: "graham33" <graham33@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.nsight_systems: fix crash
Date: Mon, 18 Mar 2024 17:06:52 +0000
Message-ID: <291471.rc1528948080@nixpkgs.nixlore.dev>
In-Reply-To: <291471.rc1528856709@nixpkgs.nixlore.dev>
References: <291471@nixpkgs.nixlore.dev> <291471.rc1528856709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291471#discussion_r1528948080
X-GitHub-Login: graham33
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

@SomeoneSerge this removed `libQtPropertyBrowser.so`, which I couldn't find anywhere in Nixpkgs. As far as I could tell is not a Qt6 library and I suspect might be an internal library to nsight-systems, hence I changed the wildcard to not remove it. I could be wrong though.
