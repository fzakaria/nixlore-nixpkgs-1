From: "mrdev023" <mrdev023@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: remove dependency on`linuxPackages.nvidia_x11`, use `autoAddDriverRunpath` instead
Date: Sat, 29 Jun 2024 08:02:46 +0000
Message-ID: <323249.c2198037840@nixpkgs.nixlore.dev>
In-Reply-To: <323249@nixpkgs.nixlore.dev>
References: <323249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/323249#issuecomment-2198037840
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange in  my side

```nix
disabledModules = [ "services/misc/ollama.nix" ];

  imports = let
    nixpkgsPr = builtins.fetchTarball {
      url = "https://github.com/abysssol/nixpkgs/archive/ollama-driver-runpath.tar.gz";
      sha256 = "1ixfvdpi2v4r9yrkvqnfk9whs8lyjhrkdph47bcznh8ak9aipr8p";
    };
  in
  [
    (import "${nixpkgsPr}/nixos/modules/services/misc/ollama.nix")
  ];
```

Seems to use default nvidia pacakge and from my OS. 550 instead of 555. 
I think, i forget something in my conf
