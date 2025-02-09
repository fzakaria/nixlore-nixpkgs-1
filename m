From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: obs-vkcapture: fails to launch on x86_64-linux
Date: Sun, 09 Feb 2025 14:29:22 +0000
Message-ID: <380512.c2646328574@nixpkgs.nixlore.dev>
In-Reply-To: <380512@nixpkgs.nixlore.dev>
References: <380512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/380512#issuecomment-2646328574
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still working fine if I:

```console
╰─λ nix repl nixpkgs
Nix 2.25.5
Type :? for help.
Loading installable 'flake:nixpkgs#'...
Added 6 variables.
nix-repl> pkgs = legacyPackages.x86_64-linux

nix-repl> obs = pkgs.wrapOBS { plugins = [ pkgs.obs-studio-plugins.obs-vkcapture ]; }

nix-repl> :b obs

This derivation produced the following outputs:
  out -> /nix/store/19br550n6mvwsirss1a0m9qgssp1wnja-wrapped-obs-studio-30.2.3

╭─pedrohlc at desktop in /home/pedrohlc
╰─λ /nix/store/19br550n6mvwsirss1a0m9qgssp1wnja-wrapped-obs-studio-30.2.3/bin/obs
```
