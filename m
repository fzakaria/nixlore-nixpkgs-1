From: "zierf" <zierf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/ollama rocm broken for RX 6900 XT.
Date: Thu, 23 Jan 2025 00:19:41 +0000
Message-ID: <375910.c2608558305@nixpkgs.nixlore.dev>
In-Reply-To: <375910@nixpkgs.nixlore.dev>
References: <375910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375910#issuecomment-2608558305
X-GitHub-Login: zierf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Try adding `services.ollama.environmentVariables.HSA_OVERRIDE_GFX_VERSION = "10.3.0";` to your system configuration. I have a `RX 6800 XT`, so you may need to adjust the GFX version.

You could also use the config [services.ollama.rocmOverrideGfx](https://search.nixos.org/options?channel=unstable&show=services.ollama.rocmOverrideGfx&from=0&size=50&sort=relevance&type=packages&query=services.ollama.rocmOverrideGfx) instead of the environment variable.

---

This works for me atm with a `RX 6900 XT`.
```Nix
  nixpkgs.config.rocmSupport = true;
```
```Nix
  services = {
    ollama = {
      enable = true;
      acceleration = "rocm";
      # Ollama Port 11434/tcp
      host = "0.0.0.0";
      port = 11434;
      openFirewall = true;
      # pin ollama v0.5.7 until nixpkgs update
      # https://github.com/NixOS/nixpkgs/issues/375359
      package = (pinPackage {
        name = "ollama";
        commit = "d0169965cf1ce1cd68e50a63eabff7c8b8959743";
        sha256 = "sha256:1hh0p0p42yqrm69kqlxwzx30m7i7xqw9m8f224i3bm6wsj4dxm05";
      });
      rocmOverrideGfx = "10.3.0";
      # additional environment variables
      # environmentVariables = { HSA_OVERRIDE_GFX_VERSION="10.3.0"; };
    };
  };
```
My pinPackage Function Definition
```SH
      pinPackage =
        {
          name,
          commit,
          sha256,
        }:
        (import (builtins.fetchTarball {
          inherit sha256;
          url = "https://github.com/NixOS/nixpkgs/archive/${commit}.tar.gz";
        }) { system = pkgs.system; }).${name};
```
Unfortunately, due to the issue [Build failure: rocmPackages.llvm.libcxx](https://github.com/NixOS/nixpkgs/issues/375745), I am currently unable to upgrade to the latest `nixpkgs` available and I continue using this revision.
```SH
NixOS/nixpkgs/5df43628fdf08d642be8ba5b3625a6c70731c19c (2025-01-16 21:27:11)
```
So there seems to be something wrong with ROCm at the moment. But now I'm also stuck on _Ollama v0.5.4_, so I had to overwrite the package version with [services.ollama.package](https://search.nixos.org/options?channel=unstable&show=services.ollama.package&from=0&size=50&sort=relevance&type=packages&query=services.ollama). If your nixpkgs already contain _Ollama v0.5.7_, you can probably omit the `services.ollama.package` property.

Very interesting that your nixpkgs seem to contain the new Ollama version, but are not yet affected by #375745.
Maybe you can also tell me the revision of the nixpkgs you are currently using?

---

Config `nixpkgs.config.rocmSupport` combined with `services.ollama.rocmOverrideGfx = "10.3.0";` should be enough to enable ROCm for our cards.

I kept [services.ollama.acceleration](https://search.nixos.org/options?channel=unstable&show=services.ollama.acceleration&from=0&size=50&sort=relevance&type=packages&query=nixpkgs.config.rocmSupport) from a previous system configuration, but the documentation says that it also automatically follows `nixpkgs.config.rocmSupport` and you can try without setting it explicitly.
