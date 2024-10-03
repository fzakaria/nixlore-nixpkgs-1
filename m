From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] darwin: change the SDK pattern, update the SDKs, and update source releases
Date: Thu, 03 Oct 2024 11:40:08 +0000
Message-ID: <346043.rc1786076690@nixpkgs.nixlore.dev>
In-Reply-To: <346043.patch.4fbe41403dfa@nixpkgs.nixlore.dev>
References: <346043@nixpkgs.nixlore.dev> <346043.patch.4fbe41403dfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346043#discussion_r1786076690
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-source-releases/default.nix b/pkgs/os-specific/darwin/apple-source-releases/default.nix
> @@ -228,22 +228,31 @@ in
> [...]
>      let
>        pname = builtins.head (lib.splitString "/" namePath);
>        appleDerivation' = stdenv: appleDerivation'' stdenv pname version sdkName sha256;
>        appleDerivation = appleDerivation' stdenv;
> -      callPackage = self.newScope { inherit appleDerivation' appleDerivation; python3 = pkgs.buildPackages.python3Minimal; };
> +      callPackage = self.newScope {
> +        inherit appleDerivation' appleDerivation mkAppleDerivation;
> +        python3 = pkgs.buildPackages.python3Minimal;

Could we reference `python3Minimal` directly instead, or is this doing override type stuff?
