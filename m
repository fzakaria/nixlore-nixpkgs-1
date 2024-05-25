From: "Frontear" <Frontear@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Renaming a vcs/flake controlled directory doesn't correctly update the store
Date: Sat, 25 May 2024 19:33:32 +0000
Message-ID: <315705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315705
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Had a directory path `./modules/nixos`, which contained paths to various modules I've written. In an effort to simplify the structure I moved all the files into the top-level `./modules` and removed the `nixos` folder. Used `git add -A` to ensure all files are visible to the flake. Ran `nixos-rebuild test --flake . --option eval-cache false`, got a "No such file or directory". Ran `ls -lah` on the store path and sure enough, it didn't find the directories but it did update the `default.nix` that I had.

Better visualization of the whole problem:

Old file tree:
```console
$ nix run nixpkgs#tree -- ./modules
./modules
├── default.nix
└── nixos
    ├── default.nix
    ├── home-files
    │   └── default.nix
    └── impermanence
        └── default.nix
```

New file tree:
```console
$ nix run nixpkgs#tree -- ./modules
./modules
├── default.nix
├── home-files
│   └── default.nix
└── impermanence
    └── default.nix
```

What the store sees (after new file tree commited):
```console
$ nix run nixpkgs#tree -- /nix/store/{store-path}/modules
├── default.nix
└── nixos
```

In the store btw, the nixos folder is completely empty.

**Steps To Reproduce**

Currently trying to create a minimal example setup that one could use, but in the meantime, I will unfortunately have to ask that you clone my dotfiles and attempt a build through them.

1. Clone my repository https://github.com/Frontear/dotfiles.git
2. Run `mv ./modules/nixos/* ./modules` to replace everything into the upper directory, them `rmdir ./modules/nixos` to remove the unnecessary folder
3. Replace the `nixosModules = import ./modules/nixos` entry in my `flake.nix` to `import ./modules` instead
4. Ensure you `git add -A` the files so flake can see it
5. Attempt to run `nixos-rebuild test --flake .`

**Expected behavior**

Store paths should correctly update, but instead they do not. You can `ls -lah` the offending store paths to see that while the `default.nix` updated correctly in the ./modules directory, the folders did not propagate.

**`nix-env --version` output**: nix-env (Nix) 2.18.2

**Additional context**

Add any other context about the problem here.

**Priorities**

Add :+1: to [issues you find important](https://github.com/NixOS/nix/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315705
