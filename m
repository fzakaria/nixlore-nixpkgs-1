From: "chayleaf" <chayleaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] gradle: add setup hook
Date: Tue, 09 Jul 2024 08:51:38 +0000
Message-ID: <272380.rc1670047584@nixpkgs.nixlore.dev>
In-Reply-To: <272380.rc1667761455@nixpkgs.nixlore.dev>
References: <272380@nixpkgs.nixlore.dev> <272380.rc1667761455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272380#discussion_r1670047584
X-GitHub-Login: chayleaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gradle/default.nix b/pkgs/development/tools/build-managers/gradle/default.nix
> @@ -179,4 +180,45 @@ rec {
> [...]
> +  wrapGradle = {
> +      lib, callPackage, mitm-cache, substituteAll, symlinkJoin, concatTextFile, makeSetupHook,
> +    }:
> +    gradle-unwrapped:
> +    lib.makeOverridable (args:
> +    let
> +      gradle = gradle-unwrapped.override args;
> +      build-support = ../../../../build-support/gradle;

the setup hook files are separate from the Gradle derivation, so where would you even passthrough them
