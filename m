From: "TimoVerbrugghe" <TimoVerbrugghe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: emulationstation-de
Date: Sat, 15 Feb 2025 11:30:21 +0000
Message-ID: <380330.c2660879671@nixpkgs.nixlore.dev>
In-Reply-To: <380330@nixpkgs.nixlore.dev>
References: <380330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380330#issuecomment-2660879671
X-GitHub-Login: TimoVerbrugghe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bath6: where exactly do you put that statement? Tried adding it into my flake config but still same error :(

```
inputs = {
    nixpkgs = {
      url = "github:NixOS/nixpkgs/nixos-24.11";
    };
    
    nixpkgs-unstable = { 
      url = "github:NixOS/nixpkgs/nixos-unstable";
    };

....

  outputs = { self, nixpkgs, nixpkgs-unstable, home-manager, home-manager-unstable, nixos-hardware, ssh-keys, nixos-generators, ... } @inputs : {
    # This is necessary for emulationstation-de
    nixpkgs-unstable.overlays = [ (self: super: { libgit2 = nixpkgs.libgit2; }) ];

    nixosConfigurations = {

      gamingserver = nixpkgs-unstable.lib.nixosSystem {
        system = "x86_64-linux";
        specialArgs = inputs;
        modules = [
          ./machines/gamingserver/configuration.nix

....

```
