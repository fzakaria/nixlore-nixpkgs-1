From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: support `lib.extendMkDerivation`
Date: Mon, 03 Mar 2025 08:14:32 +0000
Message-ID: <385830.c2693581999@nixpkgs.nixlore.dev>
In-Reply-To: <385830@nixpkgs.nixlore.dev>
References: <385830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385830#issuecomment-2693581999
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a minimal, Nix REPL-based reproducer that shows the changes of overriding behaviour.

After this PR:

```console
nixpkgs_losslesscut on  HEAD (359c7c9) [$] 
❯ nix repl
Nix 2.24.10
Type :? for help.
nix-repl> lib = import ./lib                                           

nix-repl> pkgs = import ./. { config = { allowAliases = false; checkMeta = true; }; } 

nix-repl> pkgs.phpPackages.php-parallel-lint                           
«derivation /nix/store/ydvfkm3d61pmnwnnbm7xz44j73l19vwx-php-parallel-lint-1.4.0.drv»

nix-repl> pkgs.phpPackages.php-parallel-lint.vendorHash                
"sha256-ySdLlqlGKZ6LgmAOBMkBNoCAqWrgMwE/Cj6ZEPEsCko="

nix-repl> pkgs.phpPackages.php-parallel-lint.composerVendor            
«derivation /nix/store/zpshq5qc1nl6v17dhpbb27n844z32pli-php-parallel-lint-composer-vendor-1.4.0.drv»

nix-repl> pkgs.phpPackages.php-parallel-lint.composerVendor.outputHash 
"sha256-ySdLlqlGKZ6LgmAOBMkBNoCAqWrgMwE/Cj6ZEPEsCko="

nix-repl> (pkgs.phpPackages.php-parallel-lint.overrideAttrs { vendorHash = lib.fakeHash; })                           
«derivation /nix/store/61zgmy4zd55g65c880pv7znfm5p44mxc-php-parallel-lint-1.4.0.drv»

nix-repl> (pkgs.phpPackages.php-parallel-lint.overrideAttrs { vendorHash = lib.fakeHash; }).vendorHash
"sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="

nix-repl> (pkgs.phpPackages.php-parallel-lint.overrideAttrs { vendorHas
h = lib.fakeHash; }).composerVendor
«derivation /nix/store/zpshq5qc1nl6v17dhpbb27n844z32pli-php-parallel-lint-composer-vendor-1.4.0.drv»

nix-repl> (pkgs.phpPackages.php-parallel-lint.overrideAttrs { vendorHas
h = lib.fakeHash; }).composerVendor.outputHash
"sha256-ySdLlqlGKZ6LgmAOBMkBNoCAqWrgMwE/Cj6ZEPEsCko="

```

Before this PR:

```console
nixpkgs_losslesscut on  HEAD (d857a85) [$] 
❯ nix repl
Nix 2.24.10
Type :? for help.
nix-repl> lib = import ./lib                                           

nix-repl> pkgs = import ./. { config = { allowAliases = false; checkMeta = true; }; }                                 

nix-repl> pkgs.phpPackages.php-parallel-lint                           
«derivation /nix/store/xdild3457dac1937f20lrzhnqq0546mg-php-parallel-lint-1.4.0.drv»

nix-repl> pkgs.phpPackages.php-parallel-lint.vendorHash                
"sha256-ySdLlqlGKZ6LgmAOBMkBNoCAqWrgMwE/Cj6ZEPEsCko="

nix-repl> pkgs.phpPackages.php-parallel-lint.composerVendor            
«derivation /nix/store/49k377wlvckalhqg71mba1ygmwd0k8n2-php-parallel-lint-composer-repository-1.4.0.drv»

nix-repl> pkgs.phpPackages.php-parallel-lint.composerVendor.outputHash 
"sha256-ySdLlqlGKZ6LgmAOBMkBNoCAqWrgMwE/Cj6ZEPEsCko="

nix-repl> (pkgs.phpPackages.php-parallel-lint.overrideAttrs { vendorHash = lib.fakeHash; })                           
«derivation /nix/store/7lg86qm6m9q97qdzls0hqn8sxmvvl08x-php-parallel-lint-1.4.0.drv»

nix-repl> (pkgs.phpPackages.php-parallel-lint.overrideAttrs { vendorHash = lib.fakeHash; }).vendorHash                
"sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="

nix-repl> (pkgs.phpPackages.php-parallel-lint.overrideAttrs { vendorHash = lib.fakeHash; }).composerVendor            
«derivation /nix/store/xn7pxq9djyrc8dcpqlg4kdm5i7fmskvx-php-parallel-lint-composer-repository-1.4.0.drv»

nix-repl> (pkgs.phpPackages.php-parallel-lint.overrideAttrs { vendorHash = lib.fakeHash; }).composerVendor.outputHash
"sha256-AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA="



nixpkgs_losslesscut on  HEAD (d857a85) [$] took 48s 
❯ 
```
