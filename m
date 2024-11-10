From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.dependent-sum-template: build with ghc 9.10
Date: Sun, 10 Nov 2024 21:24:55 +0000
Message-ID: <355052.rc1835785360@nixpkgs.nixlore.dev>
In-Reply-To: <355052.patch.5ab3591ad01f@nixpkgs.nixlore.dev>
References: <355052@nixpkgs.nixlore.dev> <355052.patch.5ab3591ad01f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355052#discussion_r1835785360
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
> @@ -57,6 +57,7 @@ self: super: {
>    ghc-lib-parser = doDistribute self.ghc-lib-parser_9_8_3_20241103;
>    ghc-lib-parser-ex = doDistribute self.ghc-lib-parser-ex_9_8_0_2;
>    ghc-lib = doDistribute self.ghc-lib_9_8_3_20241103;
> +  dependent-sum-template = super.dependent-sum-template_0_2_0_1; # Needed for newer TH

`super` is not necessary as it is not the same attribute

```suggestion
  dependent-sum-template = self.dependent-sum-template_0_2_0_1; # Needed for newer TH
```
