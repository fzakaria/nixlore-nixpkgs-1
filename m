From: "tcurdt" <tcurdt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package rke2: request for improvements and documentation
Date: Sat, 20 Apr 2024 00:26:29 +0000
Message-ID: <305422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/305422
X-GitHub-Login: tcurdt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Installing the package does not run rke2 - and there is no config or docs to do so.

IMO it should follow the same pattern as k3s

```
services.rke2.enable = true;
services.rke2.role = "server";
```

### Steps to reproduce

rke2 server

```
  environment.systemPackages = [
    pkgs.rke2
```

```
[root@nixos:~]# systemctl enable rke2-server.service
Failed to enable unit: Unit file rke2-server.service does not exist.

[root@nixos:~]# systemctl start rke2-server.service
Failed to start rke2-server.service: Unit rke2-server.service not found.

[root@nixos:~]# systemctl enable rke2-agent.service
Failed to enable unit: Unit file rke2-agent.service does not exist.
```

Starting it with `rke2 server` it still fails to be available as default

```
[nix-shell:~]# kubectl get pods
E0417 22:10:03.701350 1986591 memcache.go:265] couldn't get current server API group list: Get "http://localhost:8080/api?timeout=32s": dial tcp [::1]:8080: connect: connection refused
E0417 22:10:03.701573 1986591 memcache.go:265] couldn't get current server API group list: Get "http://localhost:8080/api?timeout=32s": dial tcp [::1]:8080: connect: connection refused
E0417 22:10:03.704130 1986591 memcache.go:265] couldn't get current server API group list: Get "http://localhost:8080/api?timeout=32s": dial tcp [::1]:8080: connect: connection refused
E0417 22:10:03.705225 1986591 memcache.go:265] couldn't get current server API group list: Get "http://localhost:8080/api?timeout=32s": dial tcp [::1]:8080: connect: connection refused
E0417 22:10:03.706016 1986591 memcache.go:265] couldn't get current server API group list: Get "http://localhost:8080/api?timeout=32s": dial tcp [::1]:8080: connect: connection refused
The connection to the server localhost:8080 was refused - did you specify the right host or port?
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```
nix-shell -p nix-info --run "nix-info -m"
this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/fl9z1dgjpqg4ywr85d59hs74v4003s8q-nix-info
copying path '/nix/store/fl9z1dgjpqg4ywr85d59hs74v4003s8q-nix-info' from 'https://cache.nixos.org'...
 - system: `"aarch64-linux"`
 - host os: `Linux 6.6.18-hardened1, NixOS, 24.05 (Uakari), 24.05.20240410.1042fd8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.19.2`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/root/.nix-defexpr/channels/nixpkgs`
 ```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/305422
