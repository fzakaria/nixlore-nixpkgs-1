From: "stuzenz" <stuzenz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Can=E2=80=99t_install_ollama_unstable_on_Framework16?=
Date: Sun, 04 Aug 2024 08:15:59 +0000
Message-ID: <332185.c2267421066@nixpkgs.nixlore.dev>
In-Reply-To: <332185@nixpkgs.nixlore.dev>
References: <332185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/332185#issuecomment-2267421066
X-GitHub-Login: stuzenz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My non-Framework desktop system that normally works fine (13th gen intel with Nvidia RTX 3090 passthrough to NixOS via proxmox) has just had this same issue since Ollama Version: 0.3.1

I think it is just something upstream with the wrong hash in an upstream derivation. If it was in the first level I would be able to fix it with an overlay - but I am not quite sure how to solve this one or how much time to spend on it. I should have reported it through like you have here though. Cachix doesn't seem to be matching the public key either for some of the libraries - but I don't think that is relevant ...

```
~/.dotfiles ~/.dotfiles
[sudo] password for stuart: 
building the system configuration...
warning: ignoring substitute for '/nix/store/x7xg2ahwzic3sfqjwd1rmd86lyh8m40b-libcublas-12.2.5.6' from 'https://cuda-maintainers.cachix.org', as it's not signed by any of the keys in 'trusted-public-keys'
warning: ignoring substitute for '/nix/store/dsfcp2782ccq33zmjx2xzybbl7d53pws-libcublas-12.2.5.6-dev' from 'https://cuda-maintainers.cachix.org', as it's not signed by any of the keys in 'trusted-public-keys'
warning: ignoring substitute for '/nix/store/rnyc2acy5c45pi905ic9cb2iybn35crz-libcublas-12.2.5.6-lib' from 'https://cuda-maintainers.cachix.org', as it's not signed by any of the keys in 'trusted-public-keys'
warning: ignoring substitute for '/nix/store/8ay09z12bb4fn2h2rdmjf7gc0zp67gl7-libcusolver-11.5.2.141' from 'https://cuda-maintainers.cachix.org', as it's not signed by any of the keys in 'trusted-public-keys'
warning: ignoring substitute for '/nix/store/4hbv9kfl0rncm321j89l29bdjfs1nlq5-libcusolver-11.5.2.141-dev' from 'https://cuda-maintainers.cachix.org', as it's not signed by any of the keys in 'trusted-public-keys'
warning: ignoring substitute for '/nix/store/y3khb4k396kn3pzlj4i5vbjksmlqp04g-libcusolver-11.5.2.141-lib' from 'https://cuda-maintainers.cachix.org', as it's not signed by any of the keys in 'trusted-public-keys'
error: hash mismatch in fixed-output derivation '/nix/store/6di59yfbcc7p2sbg9cd4szm8rr66diyx-source.drv':
         specified: sha256-iD7LX4OstnNL2FZKObh4z9krkN0sfUUbFEZxu6OvdBs=
            got:    sha256-ctz9xh1wisG0YUxglygKHIvU9bMgMLkGqDoknb8qSAU=
error: 1 dependencies of derivation '/nix/store/59nzmdkg1z7whv155g98x3k4d9mz200v-ollama-0.3.1.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rz90z1dy05kvkh3pddblvlyqrq1nvhp0-system-path.drv' failed to build
error (ignored): error: cannot unlink '"/tmp/nix-build-nvidia-x11-555.58.02-6.6.43.drv-15/build/NVIDIA-Linux-x86_64-555.58.02/kernel"': Directory not empty
error: 1 dependencies of derivation '/nix/store/5slqn6ixh6ig4xf2h5y7vcbpzlyk1566-unit-ollama.service.drv' failed to build
error: 1 dependencies of derivation '/nix/store/rl1vsh5g4nnx7czqnxcnd2nnhky2xk5v-nixos-system-pve-nixos-24.11.20240731.9f918d6.drv' failed to build
~/.dotfiles
➜  .dotfiles git:(main) nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.41, NixOS, 24.11 (Vicuna), 24.11.20240725.5ad6a14`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.0pre20240717_464e5925`
 - nixpkgs: `/nix/store/xblysc3prg1zqsi59fr36nj6wdiqryzp-source`

```

My config is

```
 nix.settings = {
    substituters = [
      "https://cuda-maintainers.cachix.org"
    ];
    trusted-public-keys = [
      "cuda-maintainers.cachix.org-1:0dq3bujKpuEPMCX6U4WylrUDZ9JyUG0VpVZa7CNfq5E="
    ];
  };

  system.activationScripts = {
    ollama-dir = {
      text = ''
        mkdir -p /var/lib/ollama
        chmod 755 /var/lib/ollama
      '';
      deps = [];
    };
  };

  services.ollama = {
    # package = pkgs-stable.ollama-cuda;
    package = pkgs.ollama-cuda;
    enable = true;
    openFirewall = true;
    host = "0.0.0.0";
    port = 11434;
    models = "/var/lib/ollama/models"; 
        acceleration = "cuda";
  };


```
@abysssol - thanks for all the work in maintaining this pkg and the service options. I think we might need to tag you in to check this one if you have time. Thanks! Let me know if you need more information.
