From: "wbehrens-on-gh" <wbehrens-on-gh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/kubo: ipfs daemon fails to bind to port 4001 because ipfs daemon is already running
Date: Fri, 17 Jan 2025 17:48:07 +0000
Message-ID: <374594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/374594
X-GitHub-Login: wbehrens-on-gh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Appears to be related to #312224

after enabling the kubo module `services.kubo.enable = true;` ipfs appears to fail to configure itself due to the nix store's read-only filesystem and this prevents workarounds of overwriting the IPFS_PATH variable as the ipfs service is already running but not configured properly.

### Steps to reproduce

enable kubo `services.kubo.enable = true;`

set the following sysctl values (not sure why this isn't done already?)
```nix
boot.kernel.sysctl = {
    "net.core.rmem_max" = 7500000;
    "net.core.wmem_max" = 7500000;
};
```

run `ipfs init` and `ipfs daemon` after setting `IPFS_PATH` to a writable location

### Expected behaviour

ipfs daemon starts

### Screenshots




### Relevant log output

`ipfs daemon` first run

```console
Initializing daemon...
Kubo version: 0.32.1
Repo version: 16
System version: amd64/linux
Golang version: go1.23.4
PeerID: 12D3KooWPAAPqTNA9Q12xbHzNkiNNjgNyUAYdEM22zNN6JtcVLyn
2025/01/17 11:08:26 failed to sufficiently increase receive buffer size (was: 208 kiB, wanted: 7168 kiB, got: 4882 kiB). See https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes for details.
2025-01-17T11:08:26.941-0600	ERROR	core	core/builder.go:158	constructing the node: could not build arguments for function "github.com/ipfs/kubo/core/node".PeerWith.func1 (github.com/ipfs/kubo/core/node/peering.go:30): failed to build *peering.PeeringService: could not build arguments for function "github.com/ipfs/kubo/core/node".Peering (github.com/ipfs/kubo/core/node/peering.go:14): failed to build host.Host: received non-nil error from function "github.com/ipfs/kubo/core/node/libp2p".Host (github.com/ipfs/kubo/core/node/libp2p/host.go:41): failed to listen on any addresses: [listen tcp4 0.0.0.0:4001: bind: address already in use listen tcp6 [::]:4001: bind: address already in use listen udp4 0.0.0.0:4001: bind: address already in use listen udp6 [::]:4001: bind: address already in use listen udp4 0.0.0.0:4001: bind: address already in use listen udp6 [::]:4001: bind: address already in use listen on udp: listen udp4 0.0.0.0:4001: bind: address already in use listen on udp: listen udp6 [::]:4001: bind: address already in use]

Error: constructing the node (see log for full detail): failed to listen on any addresses: [listen tcp4 0.0.0.0:4001: bind: address already in use listen tcp6 [::]:4001: bind: address already in use listen udp4 0.0.0.0:4001: bind: address already in use listen udp6 [::]:4001: bind: address already in use listen udp4 0.0.0.0:4001: bind: address already in use listen udp6 [::]:4001: bind: address already in use listen on udp: listen udp4 0.0.0.0:4001: bind: address already in use listen on udp: listen udp6 [::]:4001: bind: address already in use]
```

`ipfs daemon` after setting the mentioned sysctl values.

```console
Initializing daemon...
Kubo version: 0.32.1
Repo version: 16
System version: amd64/linux
Golang version: go1.23.4
PeerID: 12D3KooWPAAPqTNA9Q12xbHzNkiNNjgNyUAYdEM22zNN6JtcVLyn
2025-01-17T11:10:08.831-0600	ERROR	core	core/builder.go:158	constructing the node: could not build arguments for function "github.com/ipfs/kubo/core/node".PeerWith.func1 (github.com/ipfs/kubo/core/node/peering.go:30): failed to build *peering.PeeringService: could not build arguments for function "github.com/ipfs/kubo/core/node".Peering (github.com/ipfs/kubo/core/node/peering.go:14): failed to build host.Host: received non-nil error from function "github.com/ipfs/kubo/core/node/libp2p".Host (github.com/ipfs/kubo/core/node/libp2p/host.go:41): failed to listen on any addresses: [listen tcp4 0.0.0.0:4001: bind: address already in use listen tcp6 [::]:4001: bind: address already in use listen udp4 0.0.0.0:4001: bind: address already in use listen udp6 [::]:4001: bind: address already in use listen udp4 0.0.0.0:4001: bind: address already in use listen udp6 [::]:4001: bind: address already in use listen on udp: listen udp4 0.0.0.0:4001: bind: address already in use listen on udp: listen udp6 [::]:4001: bind: address already in use]

Error: constructing the node (see log for full detail): failed to listen on any addresses: [listen tcp4 0.0.0.0:4001: bind: address already in use listen tcp6 [::]:4001: bind: address already in use listen udp4 0.0.0.0:4001: bind: address already in use listen udp6 [::]:4001: bind: address already in use listen udp4 0.0.0.0:4001: bind: address already in use listen udp6 [::]:4001: bind: address already in use listen on udp: listen udp4 0.0.0.0:4001: bind: address already in use listen on udp: listen udp6 [::]:4001: bind: address already in use]
```

running `sudo lsof -i -P -n | grep 4001` shows ipfs is already listening on port 4001


### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.2-zen1, NixOS, 25.05 (Warbler), 25.05.20250114.eb62e6a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.25.3`
 - nixpkgs: `/nix/store/xb4yfxa32hsjpincdgjv7xdq9kyys8l9-source`

### Notify maintainers

@Luflosi 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/374594
