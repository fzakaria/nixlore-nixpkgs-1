From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curl: fix build failures due to needing to propagate frameworks
Date: Thu, 26 Oct 2023 16:20:03 +0000
Message-ID: <263598.rc1373430826@nixpkgs.nixlore.dev>
In-Reply-To: <263598.patch.c2a623b52a1f@nixpkgs.nixlore.dev>
References: <263598@nixpkgs.nixlore.dev> <263598.patch.c2a623b52a1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263598#discussion_r1373430826
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/adapters.nix b/pkgs/stdenv/adapters.nix
> @@ -246,4 +246,106 @@ rec {
> [...]
> +      inherit (sdkVersionAttrs) darwinMinVersion;
> +      darwinSdkVersion = if sdkVersionAttrs.darwinSdkVersion == "latest"
> +        then "11.0"
> +        else sdkVersionAttrs.darwinSdkVersion;
> +
> +      sdk = pkgs.darwin."apple_sdk_${lib.replaceStrings [ "." ] [ "_" ] darwinSdkVersion}";
> +
> +      isSDKFramework = pkg: lib.hasPrefix "apple-framework-" (lib.getName pkg);

Should we not do something similar for `apple-lib-*`? That includes things like XPC.
