From: "CrystalSplitter" <CrystalSplitter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vesktop: opening links does't work for Firefox in Wayland.
Date: Wed, 23 Apr 2025 08:41:21 +0000
Message-ID: <330916.c2823515745@nixpkgs.nixlore.dev>
In-Reply-To: <330916@nixpkgs.nixlore.dev>
References: <330916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330916#issuecomment-2823515745
X-GitHub-Login: CrystalSplitter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I've been encountering this issue with the latest vesktop, and I'm not sure how to fix it. I currently have the portal set up as so:

```nix
  # For opening links in external xdg-open browsers
  # See https://github.com/NixOS/nixpkgs/issues/330916#issuecomment-2260781383
  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    config.common.default = "kde";
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };
```

And yet, it only opens in the internal vesktop electron browser. I have `xdg-utils` installed; `xdg-open` works correctly outside of `vesktop`.

---

```
crystal@seafoam ~> nix-shell -p nix-info --run "nix-info -m"
fetching path input 'path:/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/crystal/.config/nix/nix.conf:/nix/store/n4p9523zdb0xn7r0dca4gvk96hzf15g9-plasma-workspace-6.3.4/etc/xdg/nix/nix.conf:/nix/store/86m53r69hym0828673rm2dl6figiczzj-kglobalacceld-6.3.4/etc/xdg/nix/nix.conf:/nix/store/d1kl80pfswcr0p7nvrv32wlr05b88261-baloo-6.12.0/etc/xdg/nix/nix.conf:/home/crystal/.config/kdedefaults/nix/nix.conf:/nix/store/n4p9523zdb0xn7r0dca4gvk96hzf15g9-plasma-workspace-6.3.4/etc/xdg/nix/nix.conf:/nix/store/86m53r69hym0828673rm2dl6figiczzj-kglobalacceld-6.3.4/etc/xdg/nix/nix.conf:/nix/store/d1kl80pfswcr0p7nvrv32wlr05b88261-baloo-6.12.0/etc/xdg/nix/nix.conf:/nix/store/n4p9523zdb0xn7r0dca4gvk96hzf15g9-plasma-workspace-6.3.4/etc/xdg/nix/nix.conf:/nix/store/86m53r69hym0828673rm2dl6figiczzj-kglobalacceld-6.3.4/etc/xdg/nix/nix.conf:/nix/store/d1kl80pfswcr0p7nvrv32wlr05b88261-baloo-6.12.0/etc/xdg/nix/nix.conf:/home/crystal/.config/kdedefaults/nix/nix.conf:/etc/xdg/nix/nix.conf:/home/crystal/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/crystal/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/crystal/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/b9b8mvcrbq5dy1xb4n5y59hc8axj0yzf-lix-2.91.1/share`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`
```

Yes, this is with wayland.
