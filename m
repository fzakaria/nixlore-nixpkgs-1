From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Error while creating a DigitalOcean image file
Date: Tue, 02 Jul 2024 20:10:07 +0000
Message-ID: <322588.c2204299565@nixpkgs.nixlore.dev>
In-Reply-To: <322588@nixpkgs.nixlore.dev>
References: <322588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/322588#issuecomment-2204299565
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tried on 4c547b66635455ad061d4beecaf1805810dc0428 and could not reproduce via `nix repl -f ~/nixpkgs`:
```
nix-repl> config = { imports = [ ./nixos/modules/virtualisation/digital-ocean-image.nix ]; }

nix-repl> :b (pkgs.nixos config).digitalOceanImage
trace: warning: system.stateVersion is not set, defaulting to 24.11. Read why this matters on https://nixos.org/manual/nixos/stable/options.html#opt-system.stateVersion.

This derivation produced the following outputs:
  out -> /nix/store/m9gi9w2ss7g5k3jl3bwcgzcfmvwf7saf-digital-ocean-image
```

@bratfizyk what commit of `nixpkgs` are you trying this on?
