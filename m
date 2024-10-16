From: "PedroHLC" <PedroHLC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: obs-vkcapture
Date: Wed, 16 Oct 2024 16:27:22 +0000
Message-ID: <349078.c2417327283@nixpkgs.nixlore.dev>
In-Reply-To: <349078@nixpkgs.nixlore.dev>
References: <349078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349078#issuecomment-2417327283
X-GitHub-Login: PedroHLC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just tried the same, it still pulls `qtbase-5`:

```
nix-repl> pkgs = inputs.nixpkgs.legacyPackages.x86_64-linux

nix-repl> vkcapture = pkgs.obs-studio-plugins.obs-vkcapture.override { extra-cmake-modules = pkgs.hello; }

nix-repl> :b vkcapture
error: interrupted by the user
[1/0/25 built] building unordered-containers-0.2.20
```

**EDIT**: ah, it's the 32 variant now.
