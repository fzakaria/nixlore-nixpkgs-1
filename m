From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Fine-grained GitHub personal access tokens cannot be used with pkgs.fetchFromGitHub
Date: Fri, 21 Jun 2024 11:06:24 +0000
Message-ID: <321481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/321481
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[GitHub has two types of access token](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens). Fine-grained access tokens have a number of advantages over the classic tokens, notably that they can be configured to only have access to specific private repositories, but currently using them doesn't work with `pkgs.fetchFromGitHub`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set up a private repository in GitHub that has at least one commit on the default branch.
2. Set up a fine-grained personal access token at https://github.com/settings/personal-access-tokens/new with:
    - Any name, description and expiration
    - "Only select repositories" access to the private repository set up above
    - Select "Read-only" access to every permission that has that option.
3. Set up your Nix daemon to have `NIX_GITHUB_PRIVATE_USERNAME` set to your GitHub username, and `NIX_GITHUB_PRIVATE_PASSWORD` set to the token you just created. I've done this by creating the file `/etc/nixos/nix-daemon-environment` with the following content:

    ```
    NIX_GITHUB_PRIVATE_USERNAME=me-and
    NIX_GITHUB_PRIVATE_PASSWORD=github_pat_...
    ```
    and adding the following to my `/etc/nixos/configuration.nix`:

    ```
    systemd.services.nix-daemon.serviceConfig.EnvironmentFile = "/etc/nixos/nix-daemon-environment";
    ```
4. Make sure the Nix daemon picks up the new environment (with the above, you'd need a `nixos-rebuild switch`, possibly followed by `systemctl nix-daemon.service restart`).
5. Run `nix-build -E 'let pkgs = import <nixpkgs> {}; in pkgs.fetchFromGitHub { owner = "<username>"; repo = "<repository>"; rev = "HEAD"; hash = ""; }'`
6. Note you get a 404 error from curl.

### Expected behavior
Rather than a 404 error, the repository downloads and complains about the mismatched hash.

This does work if (a) you use `forceFetchGit = true` in the arguments to `fetchFromGitHub`, (b) you use a classic access token, or (c) you patch `fetchFromGitHub` to download using the API tarball endpoint. I have a PR I'm going to submit shortly that does (c).

### Additional context
This seems like missing GitHub function, and I've also raised a ticket with GitHub Support (<https://support.github.com/ticket/personal/0/2851266>, although I suspect that's not visible to anyone but me).

### Notify maintainers

No maintainers for this module AFAICS, so I'm tagging folk who seem responsible for relevant bits of code.

@wegank @SuperSandro2000

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.153.1-microsoft-standard-WSL2, NixOS, 24.05 (Uakari), 24.05.675.805a384895c6`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.2`
 - channels(root): `"home-manager-24.05.tar.gz, nixos-24.05, nixos-unstable, nixos-wsl"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/321481
