From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] znc: sort html files to use reverse proxy correctly
Date: Sat, 20 Jan 2024 09:16:54 +0000
Message-ID: <282276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/282276
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes
Sort html files to use reverse proxy correctly with nginx.
Example nginx configuration with enable monitoring its work:
```
  services.nginx = {
    enable = true;
    enableReload = true;
    package = pkgs.angieQuic;
    recommendedGzipSettings = true;
    recommendedBrotliSettings = true;
    upstreams = {
      "znc" = {
        servers = { "127.0.0.1:5010" = { fail_timeout = "0"; }; };
        extraConfig = ''
          zone znc 256k;
        '';
      };
    };
    virtualHosts."console.example.com" = {
      locations."/" = {
        alias = "${pkgs.angie-console-light}/share/angie-console-light/html/";
      };
      locations."/api/" = {
        extraConfig = ''
          api /status/;
          api_config_files on;
          access_log off;
        '';
      };
    };
    virtualHosts."znc.example.com" = {
      root = "${pkgs.znc}/share/znc/html";
      extraConfig = ''
        status_zone znc;
      '';
      locations."/" = {
        tryFiles = "$uri @znc";
        priority = 1100;
        extraConfig = ''
          status_zone 'znc static';
          add_header Cache-Control 'public, max-age=2419200, must-revalidate';
        '';
      };
      locations."@znc" = {
        proxyPass = "http://znc";
        priority = 4100;
        extraConfig = ''
          status_zone 'znc dynamic';
          proxy_set_header Host $host;
          proxy_set_header X-Real-IP $remote_addr;
          proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
          proxy_set_header X-Forwarded-Proto $scheme;
        '';
      };
    };
  };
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
GitHub: https://github.com/NixOS/nixpkgs/pull/282276
base-commit: 4b6275c1041a05ae51bf015af753b46089130e53
