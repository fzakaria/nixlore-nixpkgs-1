From: "polyfloyd" <polyfloyd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.NetMQTTSimple: Add IO::Socket::SSL
Date: Sat, 26 Apr 2025 18:23:04 +0000
Message-ID: <402090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402090
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mqtt-simple` utility requires IO::Socket::SSL when passing --ssl on the command line:
```
$ mqtt-simple --ssl -h mqtt.dataplatform.knmi.nl:443 -s '#'
Can't locate IO/Socket/SSL.pm in @INC (you may need to install the IO::Socket::SSL module) (@INC entries checked: /nix/store/bvnw0icnbilb7zpk36bayq9rd3hbwggw-perl5.40.0-Net-MQTT-Simple-1.28/lib/perl5/site_perl/5.40.0/x86_64-linux-thread-multi /nix/store/bvnw0icnbilb7zpk36bayq9rd3hbwggw-perl5.40.0-Net-MQTT-Simple-1.28/lib/perl5/site_perl/5.40.0 /nix/store/bvnw0icnbilb7zpk36bayq9rd3hbwggw-perl5.40.0-Net-MQTT-Simple-1.28/lib/perl5/site_perl /nix/store/nkn5ylz22hb1069w8q7n76dacm6jkw4k-perl-5.40.0/lib/perl5/site_perl/5.40.0/x86_64-linux-thread-multi /nix/store/nkn5ylz22hb1069w8q7n76dacm6jkw4k-perl-5.40.0/lib/perl5/site_perl/5.40.0 /nix/store/nkn5ylz22hb1069w8q7n76dacm6jkw4k-perl-5.40.0/lib/perl5/site_perl /nix/store/nkn5ylz22hb1069w8q7n76dacm6jkw4k-perl-5.40.0/lib/perl5/site_perl -I/nix/store/bvnw0icnbilb7zpk36bayq9rd3hbwggw-perl5.40.0-Net-MQTT-Simple-1.28/lib/perl5/site_perl /nix/store/nkn5ylz22hb1069w8q7n76dacm6jkw4k-perl-5.40.0/lib/perl5/site_perl/5.40.0/x86_64-linux-thread-multi /nix/store/nkn5ylz22hb1069w8q7n76dacm6jkw4k-perl-5.40.0/lib/perl5/site_perl/5.40.0 /nix/store/nkn5ylz22hb1069w8q7n76dacm6jkw4k-perl-5.40.0/lib/perl5/5.40.0/x86_64-linux-thread-multi /nix/store/nkn5ylz22hb1069w8q7n76dacm6jkw4k-perl-5.40.0/lib/perl5/5.40.0) at /nix/store/bvnw0icnbilb7zpk36bayq9rd3hbwggw-perl5.40.0-Net-MQTT-Simple-1.28/lib/perl5/site_perl/5.40.0/Net/MQTT/Simple/SSL.pm line 5.
```
This patch adds it to the runtime dependencies.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- For non-Linux: Is sandboxing enabled in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
  - [ ] `sandbox = relaxed`
  - [ ] `sandbox = true`
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#linking-nixos-module-tests-to-a-package) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/402090
base-commit: 971c800f3aec70a0a0cbaf702e3b48d36ad26470
