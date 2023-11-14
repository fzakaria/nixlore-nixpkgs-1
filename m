From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gitkraken: commit graph not rendered
Date: Tue, 14 Nov 2023 11:29:34 +0000
Message-ID: <267434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/267434
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Since the gitkraken 9.5.1 -> 9.9.2 update (https://github.com/NixOS/nixpkgs/commit/a4c90e09f28b578d48cee150dceb3b94f5b9b554), gitkraken is not showing the commit graph anymore, making it effectively unusable.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs/a4c90e09f28b578d48cee150dceb3b94f5b9b554#gitkraken -- --disable-gpu` (does not render commit graph)
2. `NIXPKGS_ALLOW_UNFREE=1 nix run --impure nixpkgs/e6910fd16e77f1f5f15cd5e22d725d6afd6ef5ee#gitkraken -- --disable-gpu` (works, renders commit graph)

### Expected behavior
The context graph should be visible.

### Screenshots
after a4c90e09f28b578d48cee150dceb3b94f5b9b554 
![GitkrakenNonWorking](https://github.com/NixOS/nixpkgs/assets/16844216/6120e776-fc92-4aba-ab04-89b3a8fe3e6f)

before e6910fd16e77f1f5f15cd5e22d725d6afd6ef5ee 
![GitkrakenWorking](https://github.com/NixOS/nixpkgs/assets/16844216/528a76bc-5821-4aa5-bc95-87e78260a311)


### Additional context
I'm seeing the EGL erros described in #158947 without the `--disable-gpu` flag. However, I'm also seeing them in the working versions and they disappear when running with `--disable-gpu`, yet it still does not show the commit graph.

### Notify maintainers
@xNWDD 
@evanjs
@arkivm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.10, NixOS, 23.11 (Tapir), 23.11.20231104.85f1ba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/267434
