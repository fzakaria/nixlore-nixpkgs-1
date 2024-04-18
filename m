From: "chrissound" <chrissound@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Wireguard interface added for client results in build failure `line 2: .service: command not found`
Date: Thu, 18 Apr 2024 18:09:37 +0000
Message-ID: <305111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305111
X-GitHub-Login: chrissound
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Addition of the following nixos config:
```
  networking.wireguard.interfaces = {
    wg0 = {
      ips = [ "10.100.0.2/24" ];
      listenPort = 51820;

      privateKeyFile = "/etc/nixos/configs/blueberry/wireguard/private";

      peers = [
        {
          publicKey = builtins.readFile /etc/nixos/configs/XenonKiloCranberry/wireguard/public;
          allowedIPs = [ "10.100.0.1/24" ];
          endpoint = "10.100.0.1:51820"; 
          persistentKeepalive = 25;
        }
      ];
    };
  };
  ```
Upon `nixos-rebuild switch` results in:
```
...
/build/.attr-0l2nkwhif96f51f4amnlf414lhl4rv9vh8iffyp431v6s28gsr90: line 2: .service: command not found
error: builder for '/nix/store/bw22g4zy5h1bvyffsqw3y5f803hj8srk-unit-wireguard-wg0-peer-NHNLS7jGAi-faoNgB6nAaX-x2bIyNfgG8Y1srlsEyreWXY-x3d-.service.drv' failed with exit code 127
error: 1 dependencies of derivation '/nix/store/waijn4vjgs6xzgx82nk6173kx06ww4dc-system-units.drv' failed to build
copying path '/nix/store/rxz7hcq707k92n538a3aghjf793lxcmn-streaming-commons-0.2.2.1-doc' from 'https://cache.nixos.org'...
error: 1 dependencies of derivation '/nix/store/50g5izwqi6b0p4acpzz9588j1k7rlhgl-etc.drv' failed to build
error: 1 dependencies of derivation '/nix/store/mh0kw7qbyvp31vzqbp8cl199vpif94lh-nixos-system-blueberry-22.05.4694.380be19fbd2d.drv' failed to build
```
### Expected behavior
A successful nixos rebuild

### Notify maintainers

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.85, NixOS, 22.05 (Quokka), 22.05.4694.380be19fbd2d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos2009-20.09, unstable"`
 - channels(chris): `"nixos-22.05, nixos-2003-20.03, nixos-2111-21.11, nixos-22-05-latest-22.05, nixos-22-11-latest-22.11, nixos-23.05-23.05, nixos-latest-2003-20.03, nixos2003-20.03, nixos2009-20.09, nixos2305-23.05, nixos2311-23.11, unstable2, unstable3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305111
