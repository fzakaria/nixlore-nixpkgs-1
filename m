From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cudaPackages.nsight_systems: fix crash
Date: Mon, 18 Mar 2024 16:12:49 +0000
Message-ID: <291471.rc1528857749@nixpkgs.nixlore.dev>
In-Reply-To: <291471.patch.24d39d22f6cc@nixpkgs.nixlore.dev>
References: <291471@nixpkgs.nixlore.dev> <291471.patch.24d39d22f6cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291471#discussion_r1528857749
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/cuda/overrides.nix b/pkgs/development/cuda-modules/cuda/overrides.nix
> @@ -220,27 +220,29 @@ attrsets.filterAttrs (attr: _: (builtins.hasAttr attr prev)) {
> [...]
>          "nsight-systems/*/*/libstdc*"
>          "nsight-systems/*/*/libboost*"
>          "nsight-systems/*/*/lib{ssl,ssh,crypto}*"
>          "nsight-systems/*/*/lib{arrow,jpeg}*"
>          "nsight-systems/*/*/Mesa"
>          "nsight-systems/*/*/python/bin/python"
>          "nsight-systems/*/*/libexec"
> -        "nsight-systems/*/*/Plugins"

Same question. These are prebuilt binaries which means they are presumed broken, so we do want to replace them with the respective ones from Nixpkgs.
