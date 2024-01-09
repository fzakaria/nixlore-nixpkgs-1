From: "hensou" <hensou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: azure-cli: Could not start dynamically linked executable: /home/<user>/.azure/bin/bicep
Date: Tue, 09 Jan 2024 17:13:36 +0000
Message-ID: <279870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279870
X-GitHub-Login: hensou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The `azure-cli` package includes a binary `bicep` that compiles and analyses `.bicep` files.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `azure-cli`
2. Login
3. Create this simple example.bicep file:
```bicep
targetScope='subscription'

// Resource creation
resource newResourceGroup 'Microsoft.Resources/resourceGroups@2023-07-01' = {
  name: 'test'
  location: 'germanywestcentral'
  properties: {}
}

```
4. Try to deploy it with:
```console
az deployment sub create \
    --location germanywestcentral \
    --template-file example.bicep
```

### Expected behavior
It should not fail.

### Additional context
I get the following log:

```console
➜  🫠 azure-iac-experiments git:(main) ✗ az deployment sub create --location germanywestcentral                           --template-file infra/resource-group/resource-group.bicep
                                                 
Could not start dynamically linked executable: /home/hensou/.azure/bin/bicep
NixOS cannot run dynamically linked executables intended for generic
linux environments out of the box. For more information, see:
https://nix.dev/permalink/stub-ld
```

### Notify maintainers

@AkechiShiro @jonringer  

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.10, NixOS, 24.05 (Uakari), 24.05pre567011.46ae0210ce16`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279870
