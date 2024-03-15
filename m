From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [do not merge]: new bootstrap tools with local test
Date: Fri, 15 Mar 2024 17:09:15 +0000
Message-ID: <296201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296201
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

take changes from
- https://github.com/NixOS/nixpkgs/pull/295557
plus a few minor modifications so that it is possible to build the tools locally and then use them to bootstrap. need to find aarch64 testers.

1. get the changes
    ```sh
    git fetch https://github.com/NixOS/nixpkgs.git pull/296201/head:bootstrap-test
    git switch bootstrap-test

    ```
2. with sandbox enabled, build bootstrap tools and then bootstrap stdenv on aarch64-darwin (need help with this as do not have aarch64)
     ```sh
     nix-build  pkgs/top-level/release.nix -A stdenvBootstrapTools.aarch64-apple-darwin.stdenv

    ```

3. (i've done this on big-sur vm) with sandbox enabled, build bootstrap tools and then bootstrap stdenv on x64-darwin
   ```sh
    nix-build  pkgs/top-level/release.nix -A stdenvBootstrapTools.x86_64-apple-darwin.stdenv

    ```

3. cleanup -- delete the branch
    ```sh
    git switch -
    # delete the branch
    git branch -D bootstrap-test

    ```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/296201
base-commit: 7006358e6adeb5d3f31425beb35309b73bc8c80d
