From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutgen: 0.12.1 -> 1.0.0
Date: Thu, 26 Jun 2025 05:24:19 +0000
Message-ID: <420112.r2960596431@nixpkgs.nixlore.dev>
In-Reply-To: <420112@nixpkgs.nixlore.dev>
References: <420112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420112#pullrequestreview-2960596431
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Adjusting updateScript might stabilize bot behavior for new tag variants.
```console
> git tag --sort -committerdate | head -n 10
nightly-main
lutgen-studio-v0.1.0
lutgen-v1.0.0
v0.12.1
v0.12.0
v0.11.2
v0.11.1
v0.11.0
v0.10.1
v0.10.0
```
For example:
```nix
  passthru = {
    updateScript = nix-update-script {
      extraArgs = [ "--version-regex=^lutgen-v([0-9.]+)$" ];
    };
  };
```
Otherwise LGTM :+1:

---

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 420112`
Commit: `6247921ff4c5be58a315c0eea040b9281806462c`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lutgen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lutgen

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- lutgen

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- lutgen

Reviewed-by: kachick <kachick@users.noreply.github.com>
