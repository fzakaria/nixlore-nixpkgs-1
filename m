From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sunshine won't work with Cuda
Date: Sun, 28 Apr 2024 14:08:09 +0000
Message-ID: <305891.c2081496019@nixpkgs.nixlore.dev>
In-Reply-To: <305891@nixpkgs.nixlore.dev>
References: <305891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305891#issuecomment-2081496019
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced on nixos. Hardware (not sure if it matters) 5950x + 4090 running NixOS unstable. Command used to reproduce:
```
nix shell -L --expr 'let nixpkgs_r = builtins.getFlake "github:NixOS/nixpkgs/c230c3ecc26a8390b94e7202769365c4ef93b8e2"; in let pkgs = import nixpkgs_r { system = "x86_64-linux"; config = { allowUnfree = true; }; }; in with pkgs; (sunshine.override {cudaSupport = true;})'
```
then
``` sudo sunshine```

![image](https://github.com/NixOS/nixpkgs/assets/13730968/0af5589f-b558-4896-967e-7736f4035d97)
![image](https://github.com/NixOS/nixpkgs/assets/13730968/6324c66d-e2fe-417c-84f4-b6c6f5a06230)
