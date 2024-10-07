From: "MordragT" <MordragT@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ollama: oneapi version support?
Date: Mon, 07 Oct 2024 09:22:23 +0000
Message-ID: <327999.c2396385231@nixpkgs.nixlore.dev>
In-Reply-To: <327999@nixpkgs.nixlore.dev>
References: <327999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/327999#issuecomment-2396385231
X-GitHub-Login: MordragT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a easy way to pull this package in for custom flakes, i'd like to get into gpu speedup on my system as cpu is just too slow for sensible usage

Yes I provide an overlay so you should in theory just be able to:

```nix
inputs.ollama.url = "github:MordragT/nixos";

...

import nixpkgs { ... overlays = [ ollama.overlays.default ]; };

...
  services.ollama = {
    enable = true;
    package = pkgs.ollama-sycl;
    environmentVariables = {
      OLLAMA_INTEL_GPU = "1";
    };
    loadModels = [
    ];
  };
  systemd.services.ollama.serviceConfig.MemoryDenyWriteExecute = lib.mkForce false;
```
