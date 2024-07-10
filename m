From: "agj" <agj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: nodejs_20
Date: Wed, 10 Jul 2024 17:07:21 +0000
Message-ID: <326150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326150
X-GitHub-Login: agj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

I ran `nix develop --print-build-logs` with the following `flake.nix`:

```nix
{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
  };

  outputs = {
    self,
    nixpkgs,
  }: let
    pkgs = import nixpkgs {system = "x86_64-darwin";};
  in {
    devShell."x86_64-darwin" = pkgs.mkShell {
      buildInputs = with pkgs; [
        nodejs_20
      ];
    };
  };
}
```

### Build log

[Console output.](https://gist.github.com/agj/7282fda50c4d94751be7b47fd2bf7a9c)

### Additional context

- I'm on macOS Monterey (12.7.5).
- Once the `__ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__` warnings start showing, it starts looping and the process never exits.

### Notify maintainers

@cillianderoiste @aduh95

Thank you, friends, for your work and help. 🙏

### Metadata

```console
 - system: `"x86_64-darwin"`
 - host os: `Darwin 21.6.0, macOS 10.16`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.2`
 - channels(Ale): `"nixpkgs"`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326150
