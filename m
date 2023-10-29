From: "lugeha" <lugeha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NAT forwarding port range with NFTables fails to build
Date: Sun, 29 Oct 2023 00:41:13 +0000
Message-ID: <264065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/264065
X-GitHub-Login: lugeha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A NAT port forwarding rule fails to build with nftables when ranges are used.

```
error: builder for '/nix/store/sir8pvbk65zk4j6rqcj8sgwi0y78s3kc-nftables-rules.drv' failed with exit code 1;
       last 3 log lines:
       > ruleset.conf:75:26-95: Error: transport protocol mapping is only valid after transport protocol match
       >   iifname "enp41s0" dnat meta l4proto . th dport map { tcp . 8080-8090 : 10.1.3.4 . 8080-8090 } comment "port forward"
       >                     ~~~~ ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       For full logs, run 'nix log /nix/store/sir8pvbk65zk4j6rqcj8sgwi0y78s3kc-nftables-rules.drv'.
```

This is also the entirety of _nix log /nix/store/sir8pvbk65zk4j6rqcj8sgwi0y78s3kc-nftables-rules.drv_.

### Steps To Reproduce
Steps to reproduce the behavior:

```
networking.nftables.enable = true;
networking.nat.forwardPorts = [
    { sourcePort = "8080:8090"; proto = "tcp"; destination = "10.1.3.3:8080-8090";}
];
```

### Expected behavior

The nfables-rules derivation should compile.

### Additional context

Using a single port rule, or disabling nftables results in a successful build.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20231019.7c9cc5a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/264065
