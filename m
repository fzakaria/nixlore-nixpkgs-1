From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wrapNeovimUnstable: fix meta.position
Date: Mon, 12 Aug 2024 02:58:18 +0000
Message-ID: <334036.c2283034704@nixpkgs.nixlore.dev>
In-Reply-To: <334036@nixpkgs.nixlore.dev>
References: <334036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334036#issuecomment-2283034704
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/4e7d996aa858660e3261b4834ab00415cfe9b0fe/pkgs/stdenv/generic/make-derivation.nix#L522-L527

Technically we could also `removeAttrs` the description and then set it again below:


```
$ bat --style numbers -r '204:210' pkgs/applications/editors/neovim/wrapper.nix
 204 ~ │     meta = (builtins.removeAttrs neovim-unwrapped.meta ["description" "position" "outputsToInstall"]) // {
 205   │       # To prevent builds on hydra
 206   │       hydraPlatforms = [];
 207   │       # prefer wrapper over the package
 208   │       priority = (neovim-unwrapped.meta.priority or 0) - 1;
 209 + │       description = "silly test";
 210   │     };

$ nix eval --impure --expr 'with import ./. {}; neovim.meta.position'
"/mnt/scratch/nixpkgs/pkgs/applications/editors/neovim/wrapper.nix:209"
```

 but I thought that was kind of silly.

EDIT: I guess we wouldn't have to `removeAttrs` it at that point, eh
