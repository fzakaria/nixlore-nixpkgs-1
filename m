From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE file open/save dialogs cannot mount CIFS shares when used by Firefox through XDG Portal
Date: Tue, 20 Feb 2024 18:55:49 +0000
Message-ID: <290237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/290237
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the following entry in my `/etc/fstab`:

```
//server/Share /mnt/share cifs x-systemd.automount,noauto,x-systemd.idle-timeout=60,x-systemd.device-timeout=5s,x-systemd.mount-timeout=5s,credentials=/run/agenix/samba-password,uid=1000,gid=100 0 0
```

I have XDG portals enabled:

```
  xdg = {
    portal = {
      enable = true;
      xdgOpenUsePortal = true;
    };
  };
```

When I'm trying to open `/mnt/share` in Firefox (which properly uses KDE file dialogs), I'm getting the following message unless I've accessed the path outside of Firefox before:

```
An error occurred while accessing '/mnt/share', the system responded: This program is not installed setuid root -  "user" CIFS mounts not supported.
```

```
❯ nix-shell -p nix-info --run "nix-info -m"
these 5 paths will be fetched (0.68 MiB download, 9.97 MiB unpacked):
  /nix/store/hnz8p5w9xc0ivsiyrgky6f6h7sjb28a5-file-5.45
  /nix/store/y83pz60av31hpr11zlbvc7bb93bk5fkd-gnu-config-2023-09-19
  /nix/store/452v8bl3sjaq4kil1d9vqxc5vns4cvpp-gnumake-4.4.1
  /nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux
  /nix/store/j0blrlhddcnqgq1v1cd4pfggjr2wah8n-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/y83pz60av31hpr11zlbvc7bb93bk5fkd-gnu-config-2023-09-19' from 'https://cache.nixos.org'...
copying path '/nix/store/hnz8p5w9xc0ivsiyrgky6f6h7sjb28a5-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/452v8bl3sjaq4kil1d9vqxc5vns4cvpp-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/j0blrlhddcnqgq1v1cd4pfggjr2wah8n-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/d4jf1cbbk494zwgbqz31pxgigpsbh6w2-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.5, NixOS, 24.05 (Uakari), 24.05.20240218.13e47ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/290237
