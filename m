From: "kranners" <kranners@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bruno on 24.05-darwin
Date: Fri, 14 Jun 2024 05:01:54 +0000
Message-ID: <319720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/319720
X-GitHub-Login: kranners
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

- Attempt to build `bruno` on `nixpkgs-24.05-darwin`

Sample shell.nix:
```nix
let
  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/tarball/nixpkgs-24.05-darwin";
  pkgs = import nixpkgs {
    config = {
      allowUnfree = true;
    };
    overlays = [ ];
  };
in

pkgs.mkShellNoCC { packages = [ pkgs.bruno ]; }
```

### Build log

https://gist.github.com/kranners/1aef721fc58bd4e683572e9d475f0e21

### Additional context

This is on an M2 chip, and it seems the issue is with node-canvas not being able to install due to missing giflib.

Building with:
```nix
packages = [
    (pkgs.bruno.overrideAttrs (old: {
      buildInputs = old.buildInputs ++ [
        pkgs.giflib
      ];
    }))
];
```

Fixes this.

### Notify maintainers

@gepbird @kashw2 @lucasew @mattpolzin @water-sucks 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.4.0, macOS 14.4.1`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - nixpkgs: `not found`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/319720
