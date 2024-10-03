From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 20:34:15 +0000
Message-ID: <346043.rc1786814465@nixpkgs.nixlore.dev>
In-Reply-To: <346043.rc1786077135@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.rc1786077135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786814465
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -228,22 +228,31 @@ in
> [...]
>    applePackage' = namePath: version: sdkName: sha256:
>      let
>        pname = builtins.head (lib.splitString "/" namePath);
>        appleDerivation' = stdenv: appleDerivation'' stdenv pname version sdkName sha256;
>        appleDerivation = appleDerivation' stdenv;
> -      callPackage = self.newScope { inherit appleDerivation' appleDerivation; python3 = pkgs.buildPackages.python3Minimal; };
> +      callPackage = self.newScope {
> +        inherit appleDerivation' appleDerivation mkAppleDerivation;

That’s from the old pattern. This commit is setting things up to introduce the new pattern gradually by making `mkAppleDerivation` available in the old source release build process.
