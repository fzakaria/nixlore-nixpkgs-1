From: "JoshWoodArup" <JoshWoodArup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetch-npm-deps should support different authorization schemes
Date: Fri, 12 Jul 2024 16:50:18 +0000
Message-ID: <326603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326603
X-GitHub-Login: JoshWoodArup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The fetch-npm-deps tool allows specifying a `NIX_NPM_TOKENS` environment variable to authenticate alternative registries. However, this automatically inserts a `Bearer` authorization scheme. This is not always what's needed. In particular, Azure DevOps package repositories use basic authentication with a personal access code. There should be a way to specify alternate schemes. A few ways I've been thinking this could be achieved in a (hopefully) backwards compatible way:

1. There could be a check for a prefix in the environment value. If none is found, `Bearer` is used as currently.
2. There could be a check as to whether the value contains a colon. If it does, base 64 encode and use basic authorization.
3. A different environment variable could be used.
4. The value type could be allowed to be an object specifying the scheme.

[Relevant Code](https://github.com/NixOS/nixpkgs/blob/2d419e7e0024cb7448aace8faf64b2c6ff26a70d/pkgs/build-support/node/fetch-npm-deps/src/util.rs#L40)

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.146.1-microsoft-standard-WSL2, Ubuntu, 22.04.4 LTS (Jammy Jellyfish), nobuild`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.23.3`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326603
