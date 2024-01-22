From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: opentofu: plugins not found due to missing registry override
Date: Mon, 22 Jan 2024 22:06:23 +0000
Message-ID: <283015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/283015
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

`opentofu.withPlugins` still fails to override `registry.terraform.io` to `registry.opentofu.org`.
as a result of this, it will fail to find used plugins, searching in a nix store path containing `registry.terraform.io` rather than `registry.opentofu.org`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use `opentofu.withPlugins`
2. use a plugin in a `.tf`, e.g.:

    ```tf
    terraform {
      required_providers {
        nomad = {
          source = "hashicorp/nomad"
        }
      }
    }
    
    provider "nomad" {
      address = "http://127.0.0.1:4646"
    }
    ```

3. run `tofu init`
4. find error not unlike:

    ```
    │ Error: Failed to query available provider packages
    │ 
    │ Could not retrieve the list of available versions for provider hashicorp/nomad: provider registry.opentofu.org/hashicorp/nomad was not found in any of
    │ the search locations
    │ 
    │   - /nix/store/gaybr4b1wqlkfyppd0bnb0qwszki3az5-opentofu-1.6.0-rc1/libexec/terraform-providers
    ```

### Expected behavior
plugins work using opentofu as well

### Screenshots
-

### Additional context

- note this technically applies to both `withPlugins` as well as its derivatives like `full` and `passthru`.
- while a workaround might be [patching this](https://github.com/NixOS/nixpkgs/compare/master...KiaraGrouwstra:nixpkgs:opentofu-plugins-from-tofu-registry) to straight-up override the plugin domains, it would be nice to get a proper solution here i.e. that would not break the plugins for terraform.

### Notify maintainers

@gmemstr
@nickcao
@zowoq

### Metadata

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.0-zen2, NixOS, 24.05 (Uakari), 24.05.20240114.dd5621d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(kiara): `"home-manager"`
 - channels(root): `""`
 - nixpkgs: `/nix/store/sl31dgnpwinzvzhh7ak2rx3h6w7kbb30-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/283015
