From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: chromium
Date: Wed, 21 Feb 2024 15:08:31 +0000
Message-ID: <290446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290446
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `chromium` with the `ungoogled` attribute set to `true`:

```nix
environment.systemPackages = with pkgs; [
  (chromium.override {
    ungoogled = true;
  })
  ...
];
```

2. Try to rebuild

### Build log

```console
[root@nixos:/etc/nixos]# nixos-rebuild dry-run --flake .#gavin-laptop-nixos-1
building the system configuration...
error:
       … while calling the 'head' builtin

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/attrsets.nix:922:11:

          921|         || pred here (elemAt values 1) (head values) then
          922|           head values
             |           ^
          923|         else

       … while evaluating the attribute 'value'

         at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/lib/modules.nix:807:9:

          806|     in warnDeprecation opt //
          807|       { value = builtins.addErrorContext "while evaluating the option `${showOption loc}':" value;
             |         ^
          808|         inherit (res.defsFinal') highestPrio;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: attribute 'ungoogled-patches' missing

       at /nix/store/a763lrpz1xymjm9bddh6hagzyq01xkz8-source/pkgs/applications/networking/browsers/chromium/common.nix:121:14:

          120|   ungoogler = ungoogled-chromium {
          121|     inherit (upstream-info.deps.ungoogled-patches) rev hash;
             |              ^
          122|   };
```

### Additional context

I am using flakes.

### Notify maintainers

@networkException @emilylange 

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@nixos:/etc/nixos]# nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.78, NixOS, 23.11 (Tapir), 23.11.20240218.e0da498`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290446
