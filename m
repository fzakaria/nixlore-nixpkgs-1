From: "roman3pm" <roman3pm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GLFW 3.4 does not work correctly with wayland
Date: Tue, 28 May 2024 16:34:51 +0000
Message-ID: <315397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/315397
X-GitHub-Login: roman3pm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Recently, I used `glfw-wayland` for my little project on OpenGL, and it worked fine. However, after the `glfw` `3.4` update, my application refuses to run with an error `code 65537: "The GLFW library is not initialized"`. This definitely seems to be an issue with the new version. For comparison, `glfw-wayland` `3.3.8` from `nixos-23.11` works flawlessly without any tinkering required.

### Steps To Reproduce
I use this flake configuration
```nix
{
  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, ... }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      makeShell = pkgs.mkShell.override { stdenv = pkgs.clangStdenv; };
    in
    {
      devShells.${system}.default = makeShell {
        name = "env";
        nativeBuildInputs = with pkgs; [
          cmake
          clang-tools
        ];
        buildInputs = with pkgs; [
          glfw-wayland
          glm
          assimp
        ];
      };
    };
}
```
### Notify maintainers

@getchoo

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1, NixOS, 24.11 (Vicuña), 24.11.20240524.bfb7a88`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.2`
 - channels(roz): `"home-manager"`
 - nixpkgs: `/nix/store/z71lmgd0ydfnax1b13zbrls5idf1y7ak-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/315397
