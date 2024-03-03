From: "ashuramaruzxc" <ashuramaruzxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: unbound: checkconf fails when remote-control is enabled
Date: Sun, 03 Mar 2024 12:32:58 +0000
Message-ID: <293001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/293001
X-GitHub-Login: ashuramaruzxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. upgrade to the latest nixos-unstable-small build
2. `nix build .#nixosConfigurations."system-name".config.system.build.toplevel`

### Build log

```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/f0i2z6rwki5p5r5jdj1mf5lqbklb5idq-unbound-checkconf.drv^*'
/build/state/unbound_server.key: No such file or directory
[1709468667] unbound-checkconf[8:0] fatal error: server-key-file: "/build/state/unbound_server.key" does not exist
```
### Configuration
```nix
unbound = {
      enable = true;
      enableRootTrustAnchor = true;
      resolveLocalQueries = true;
      settings = {
        server = {
          verbosity = 2;
          interface = [
            "127.0.0.1"
            "::1"
            "172.16.31.1"
            "fd17:216b:31bc:1::1"
          ];
          do-ip4 = "yes";
          do-ip6 = "yes";
          do-udp = "yes";
          do-tcp = "yes";
          harden-glue = "yes";
          harden-dnssec-stripped = "yes";
          edns-buffer-size = 1232;
          prefetch = "yes";
          prefetch-key = "yes";
          num-threads = "2";
          hide-identity = "yes";
};
```

### Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.74-xanmod1, NixOS, 24.05 (Uakari), 24.05.20240207.f8e2ebd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

@ajs124

---
GitHub: https://github.com/NixOS/nixpkgs/issues/293001
