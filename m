From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] splice.nix: make `pkgs` `splicedPackages`
Date: Fri, 01 Nov 2024 16:58:33 +0000
Message-ID: <349316.rc1826064971@nixpkgs.nixlore.dev>
In-Reply-To: <349316.patch.a27e48e1b245@nixpkgs.nixlore.dev>
References: <349316@nixpkgs.nixlore.dev> <349316.patch.a27e48e1b245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349316#discussion_r1826064971
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

Oh yeah https://github.com/NixOS/nixpkgs/pull/58327
If the `pkgs` used in `all-packages.nix` was `__splicedPackages` it would break with infinite recursion

```
nix-repl> pkgsStatic.pkgs1.bash ? __spliced
false

nix-repl> pkgsStatic.pkgs1.pkgs.bash ? __spliced
true
```

The `pkgs` in `patchutils = pkgs.patchutils_0_3_3;` in `all-packages.nix` is coming from this `pkgs:` https://github.com/NixOS/nixpkgs/blob/b6e486730fc875ec79a3dea0f1f46eaf9f6ffa9d/pkgs/top-level/all-packages.nix#L9
instead of the `pkgs` in `with pkgs;`
