From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.apple_sdk_12_3: init at 12.3
Date: Fri, 12 Jul 2024 02:29:56 +0000
Message-ID: <326406.rc1675026437@nixpkgs.nixlore.dev>
In-Reply-To: <326406.rc1674951446@nixpkgs.nixlore.dev>
References: <326406@nixpkgs.nixlore.dev> <326406.rc1674951446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326406#discussion_r1675026437
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-12.3/libcharset.nix b/pkgs/os-specific/darwin/apple-sdk-12.3/libcharset.nix
> @@ -0,0 +1,20 @@
> +{
> +  stdenvNoCC,
> +  buildPackages,
> +  darwin-stubs,
> +}:
> +
> +stdenvNoCC.mkDerivation {

I cleaned up the derivations to use `buildCommand` and copy the files to avoid requiring the full set of stubs for a tiny header. For darwin-stubs, I ended up setting `preferLocalBuild = true` and `allowSubstitutes = false`, which is all that `runCommandLocal` does.
