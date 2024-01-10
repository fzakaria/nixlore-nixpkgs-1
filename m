From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] tree-wide: cudaPackages attributes should not cause default eval to fail
Date: Wed, 10 Jan 2024 17:25:52 +0000
Message-ID: <274319.c1885288424@nixpkgs.nixlore.dev>
In-Reply-To: <274319@nixpkgs.nixlore.dev>
References: <274319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274319#issuecomment-1885288424
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
❯ nix repl
Welcome to Nix 2.19.2. Type :? for help.
nix-repl> :l <nixpkgs>                                                         
Added 20031 variables.
nix-repl> pkgs = import <nixpkgs> { system = "x86_64-linux"; crossSystem = "aarch64-linux"; config.cudaCapabilities = [ "7.2" ]; }
nix-repl> lib.meta.availableOn pkgs.hostPlatform pkgs.cudaPackages.cuda_compat
true
nix-repl> lib.meta.availableOn pkgs.buildPlatform pkgs.cudaPackages.cuda_compat
false
```
How about that
