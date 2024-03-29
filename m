From: "albertodonato" <albertodonato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Incus from unstable channel not starting
Date: Fri, 29 Mar 2024 20:45:13 +0000
Message-ID: <300081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/300081
X-GitHub-Login: albertodonato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The incus service with the unstable package is failing to start. Looking at the journalctl log I see this error:

`incusd[211777]: Error: exec: "ip": executable file not found in $PATH`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the unstable package (`/nix/store/ll0k1kv97gskvxdnzr2qfkqpx7pwq7hm-incus-0.6.0`)
2. Enable the service
3. Look at the log with `journalctl -ef -u incus`

### Expected behavior
The service should start once enabled.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```

$ nix-shell -p nix-info --run "nix-info -m"
these 2 paths will be fetched (0.02 MiB download, 0.11 MiB unpacked):
  /nix/store/ihhhd1r1a2wb4ndm24rnm83rfnjw5n0z-gcc-wrapper-12.3.0
  /nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux
copying path '/nix/store/ihhhd1r1a2wb4ndm24rnm83rfnjw5n0z-gcc-wrapper-12.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/10i1kjjq5szjn1gp6418x8bc1hswqc90-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.82, NixOS, 23.11 (Tapir), 23.11.5648.44733514b72e`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/300081
