From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos/nginx: change position acmeLocation in nginx configuration
Date: Sat, 23 Dec 2023 09:51:39 +0000
Message-ID: <276260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/276260
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Change position acmeLocation in nginx configuration
Before:
```
  server {
    listen 0.0.0.0:443 quic ;
    listen 0.0.0.0:443 ssl ;
    listen [::0]:443 quic ;
    listen [::0]:443 ssl ;
    server_name example.com ;
    http3 on;
    http3_hq on;
    # Rule for legitimate ACME Challenge requests (like /.well-known/acme-challenge/xxxxxxxxx)
    # We use ^~ here, so that we don't check any regexes (which could
    # otherwise easily override this intended match accidentally).
    location ^~ /.well-known/acme-challenge/ {
      root /var/lib/acme/acme-challenge;
      auth_basic off;
    }
    root /var/www;
    ssl_certificate /var/lib/acme/example.com/fullchain.pem;
    ssl_certificate_key /var/lib/acme/example.com/key.pem;
    ssl_trusted_certificate /var/lib/acme/example.com/chain.pem;
    add_header Alt-Svc 'h3=":$server_port"; ma=86400';
    location / {
      try_files uri =404;
    }
  }
```
After:
```
  server {
    listen 0.0.0.0:443 quic ;
    listen 0.0.0.0:443 ssl ;
    listen [::0]:443 quic ;
    listen [::0]:443 ssl ;
    server_name example.com ;
    http3 on;
    http3_hq on;
    ssl_certificate /var/lib/acme/example.com/fullchain.pem;
    ssl_certificate_key /var/lib/acme/example.com/key.pem;
    ssl_trusted_certificate /var/lib/acme/example.com/chain.pem;
    add_header Alt-Svc 'h3=":$server_port"; ma=86400';
    root /var/www;
    location ^~ /.well-known/acme-challenge/ {
      root /var/lib/acme/acme-challenge;
      auth_basic off;
    }
    location / {
      try_files uri =404;
    }
  }
```
## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [x] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [24.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2405.section.md) (or backporting [23.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2305.section.md) and [23.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2311.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/276260
base-commit: d3252cdceaf087f377ff5f61c43a666847027a0e
