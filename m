From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tpm2-pytss: fix build via a patch for newer cryptography
Date: Sun, 11 Feb 2024 18:16:52 +0000
Message-ID: <287804.rc1485640052@nixpkgs.nixlore.dev>
In-Reply-To: <287804.patch.0e175ccc4a55@nixpkgs.nixlore.dev>
References: <287804@nixpkgs.nixlore.dev> <287804.patch.0e175ccc4a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287804#discussion_r1485640052
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
> @@ -55,6 +55,15 @@ buildPythonPackage rec {
> [...]
>  
> +    # Inheritance in newer cryptography is not possible anymore
> +    # for `RSAPrivateNumbers` because of a Rust implementation.
> +    # https://github.com/tpm2-software/tpm2-pytss/pull/562
> +    (fetchpatch {
> +      name = "fix-newer-cryptography-42-0-1-support.patch";
> +      url = "https://github.com/tpm2-software/tpm2-pytss/commit/0fbb9d099370c0a7031dd13990986538f586836a.patch";
> +      sha256 = "sha256-xnQIr4/iJra0+rn5estVqSvG8pXcuwWykmmayBpCzgw=";

```suggestion
      hash = "sha256-xnQIr4/iJra0+rn5estVqSvG8pXcuwWykmmayBpCzgw=";
```
