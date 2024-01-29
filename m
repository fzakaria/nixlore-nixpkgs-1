From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cachix: 1.6.1 -> 1.7
Date: Mon, 29 Jan 2024 16:00:02 +0000
Message-ID: <279600.c1915012453@nixpkgs.nixlore.dev>
In-Reply-To: <279600@nixpkgs.nixlore.dev>
References: <279600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279600#issuecomment-1915012453
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar how can I now override the nix package in cachix?
The current variant gives an error
```
  nixpkgs.overlays = [
    (self: super: {
      cachix = super.cachix.override {
        nix = pkgs.haskellPackages.hercules-ci-cnix-store.passthru.nixPackage.override { withAWS = false; };
      };
```

```
       error: attribute 'override' missing

       at /etc/nixos/generic/overlays/default.nix:16:16:

           15|     (self: super: {
           16|       cachix = super.cachix.override {
             |                ^
           17|         nix = pkgs.haskellPackages.hercules-ci-cnix-store.passthru.nixPackage.override { withAWS = false; };
```
