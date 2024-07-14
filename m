From: "abysssol" <abysssol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos - ollama - NVIDIA GeForce RTX 3060 Cuda not working
Date: Sun, 14 Jul 2024 17:05:50 +0000
Message-ID: <326913.c2227415530@nixpkgs.nixlore.dev>
In-Reply-To: <326913@nixpkgs.nixlore.dev>
References: <326913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326913#issuecomment-2227415530
X-GitHub-Login: abysssol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe you should try setting `services.xserver.videoDrivers = ["nvidia"];`? It seems to influence `services.xserver.drivers`, which could potentially be read by other nixos modules even if you don't use xserver.

Have you tried a minimal ollama config with just the following? Maybe `host` or one of the env vars is actually interfering?
``` nix
services.ollama = {
  enable = true;
  acceleration = "cuda";
};
```

Also, if you just want to use unstable ollama I would recommend the following with a base of stable nixos-24.05, where `unstable` is imported from a separate nixpkgs-unstable flake input:
``` nix
services.ollama = {
  enable = true;
  acceleration = "cuda";
  package = unstable.ollama;
};
```

---

Also, are you aware that your `enableNetowrking` option is misspelled with the `wo` swapped to `ow`? As is `homeMangerVersion`, with the `nag` dropping the `a` to `ng`.
