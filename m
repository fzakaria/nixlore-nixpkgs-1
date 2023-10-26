From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] curl: fix build failures due to needing to propagate frameworks
Date: Thu, 26 Oct 2023 16:54:37 +0000
Message-ID: <263598.rc1373471875@nixpkgs.nixlore.dev>
In-Reply-To: <263598.rc1373430826@nixpkgs.nixlore.dev>
References: <263598@nixpkgs.nixlore.dev> <263598.rc1373430826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263598#discussion_r1373471875
X-GitHub-Login: reckenrode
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

Eventually. That’s something I’d like to review in conjunction with or after #229210. There’s not a lot of consistency outside of the framework case, and I didn’t want to make the scope of this too broad. That’s why I’m calling it an MVP and keeping it limited to these packages. There’s still a lot of work left before we could conceivably do a tree-wide switch to the adapter over using `apple_sdk_11_0.callPackage`.
