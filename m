From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `isabelle vscode` fails to open
Date: Mon, 18 Dec 2023 09:02:34 +0000
Message-ID: <275159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/275159
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing the `isabelle` package, which includes a custom version of VSCodium bundled with it, running the command to open vscode: `isabelle vscode` gives an error and VSCodium fails to open.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `isabelle` from Nixpkgs
2. Run `isabelle vscode`

### Expected behavior
VSCodium for Isabelle should open, and at least simple tasks should work without causing it to crash.

### Additional context
The error message includes: 
```line 1: /nix/store/mspv1kcd22m9zx50x6hlj1scfb7vygbh-isabelle-2023/Isabelle2023/contrib/vscodium-1.70.1/x86_64-linux/electron: cannot execute: required file not found```
when Nixpkgs commit ca16221251951e9c6261a1a2bb4f9389038d3632 is used as `pkgs` for `isabelle` and a similar error currently occurs when using the `nixos-unstable` channel.

### Notify maintainers
@jwiegley @jvanbruegge 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[daniel@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4, NixOS, 24.05 (Uakari), 24.05pre556224.2c7f3c0fb7c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - channels(daniel): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

I tried to fix this myself, but was not able to. At one point I got VSCodium to launch, but it would crash upon opening the integrated terminal in Isabelle's VSCodium and it didn't seem like Isabelle was running properly either.

Thanks in advance for your help and for all you do as maintainers! 😃
Please let me know if I can help in any way.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/275159
