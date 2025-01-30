From: "code-instable" <code-instable@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clisp
Date: Thu, 30 Jan 2025 00:49:39 +0000
Message-ID: <375616.c2623276351@nixpkgs.nixlore.dev>
In-Reply-To: <375616@nixpkgs.nixlore.dev>
References: <375616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375616#issuecomment-2623276351
X-GitHub-Login: code-instable
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if the current version of clisp [does not currently build on macos](https://hydra.nixos.org/job/nixpkgs/trunk/clisp.aarch64-darwin/all), you can overlay the package with [the latest version that builds](https://hydra.nixos.org/build/284797033#tabs-buildinputs) with :

```nix
inputs = {
	# ⟩ clisp
    # clisp-2.50pre20230112
    # —————————————————————————————————————————————————————————————————————————————————————————————————— #
    # > clang: error: unknown argument: '-no_fixup_chains'                                               #
    # > ./clisp-link: failed in /private/tmp/nix-build-clisp-2.50pre20230112.drv-0/source/builddir/full  #
    # > make: *** [Makefile:2358: full] Error 1                                                          #
    # For full logs, run 'nix log /nix/store/p42dmjfx24v5v3mjaqqkzr61dm8hgp6q-clisp-2.50pre20230112.drv' #
    # —————————————————————————————————————————————————————————————————————————————————————————————————— #
    # https://hydra.nixos.org/job/nixpkgs/trunk/clisp.aarch64-darwin/all                                 #
    # https://hydra.nixos.org/build/284797033#tabs-buildinputs                                           #
    # revision of nixpkgs : `da320e5472f021b96a883f71fc525ca0e4815273`                                   #
    # —————————————————————————————————————————————————————————————————————————————————————————————————— #
    nixpkgs-clisp_2_50pre20230112.url = "github:NixOS/nixpkgs/da320e5472f021b96a883f71fc525ca0e4815273";
};
outputs = { 
	# 🚧 ===      pinning     === 🚧
      nixpkgs-clisp_2_50pre20230112,
    # 🚧 === ---------------- === 🚧
}@inputs:
let
	configuration = { pkgs, config, ... }: {
		# override the packages for which we need a downgrade
      # https://nixos.wiki/wiki/Overlays
      nixpkgs.overlays = [
        # Overlay: Use `self` and `super` to express
        # the inheritance relationship
        (self: super: {
          # ruff-lsp = nixpkgs-ruff-0_9_1.legacyPackages.${system}.ruff-lsp;
          clisp = nixpkgs-clisp_2_50pre20230112.legacyPackages.${system}.clisp;
        })
      ];
...
```


edit : it now builds properly, but I still leave the solution here as it might help people deal with future problems
