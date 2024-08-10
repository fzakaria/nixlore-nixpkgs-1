From: "hannesg" <hannesg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Alias @astrojs/language-server is still in node-packages.nix
Date: Sat, 10 Aug 2024 12:42:20 +0000
Message-ID: <333677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333677
X-GitHub-Login: hannesg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The nodejs package "@astrojs/language-server" fails after merging #309100 with:

```
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'shell'
         whose name attribute is located at /nix/store/vkyrj85l215ycifp3rx7hq2rirxw0rrc-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:334:7

       … while evaluating attribute 'buildInputs' of derivation 'shell'

         at /nix/store/vkyrj85l215ycifp3rx7hq2rirxw0rrc-nixpkgs/nixpkgs/pkgs/stdenv/generic/make-derivation.nix:381:7:

          380|       depsHostHost                = elemAt (elemAt dependencies 1) 0;
          381|       buildInputs                 = elemAt (elemAt dependencies 1) 1;
             |       ^
          382|       depsTargetTarget            = elemAt (elemAt dependencies 2) 0;

       error: Alias @astrojs/language-server is still in node-packages.nix
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use nixpkgs unstable channel on a commit after `d128948f8c90`
2. Run `nix-shell -p "nodePackages.\"@astrojs/language-server\""`

### Expected behavior
The package should still work as it did in the commit before. If the package is up for removal there should be a clean migration path.

### Additional context
This package is used in nixvim ( https://github.com/nix-community/nixvim/blob/4852f94f8ccae551514df0092a077014bafb95ca/plugins/lsp/language-servers/default.nix#L31 ) and the change broke automatic update.

### Notify maintainers

@pyrox0

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.8.0-39-generic, Ubuntu, 24.04 LTS (Noble Numbat), nobuild`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.18.4`
 - channels(hag): `"home-manager, nixpkgs"`
 - nixpkgs: `/home/hag/.nix-defexpr/channels/nixpkgs
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333677
