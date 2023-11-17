From: "malkmusl" <malkmusl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 'GstBase', version '1.0' not found
Date: Fri, 17 Nov 2023 04:07:02 +0000
Message-ID: <268021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268021
X-GitHub-Login: malkmusl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error connecting to graphical console:
Error opening SPICE console: Typelib file for namespace 'GstBase', version '1.0' not found
after updating darivation

### Steps To Reproduce
Steps to reproduce the behavior:
1. created a new Linux Kvm (Fedora 39)
2. Everything else default presented by virt-manager
3. Start VM not working
4. added this to nix configuration
    ```(virt-manager.overrideAttrs (old: {
      propagatedBuildInputs = [
        gst_all_1.gst-plugins-base
        gst_all_1.gst-plugins-good
      ];

      nativeBuildInputs = lib.lists.subtractLists [ wrapGAppsHook ] old.nativeBuildInputs;
      buildInputs = lib.lists.subtractLists [
        gst_all_1.gst-plugins-base
        gst_all_1.gst-plugins-good
      ]
        old.buildInputs
      ++ [
        python3.pkgs.pygobject3
        python3.pkgs.libvirt
        python3.pkgs.libxml2
        python3.pkgs.requests
      ];

    }))
   ```
5. tryed again to start the vm

### Expected behavior
The resulting VM window should show the video output of the VM.

### Screenshots
![282985916-f9736653-4ab6-454c-9ebf-a771cac361bf](https://github.com/NixOS/nixpkgs/assets/56474599/8f773fc4-22a2-4119-bf20-67e62a88b216)


### Notify maintainers

@qknight @offline @fpletz @globin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.62, NixOS, 23.11 (Tapir), 23.11pre546599.e44462d6021b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268021
