From: "dbrgn" <dbrgn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] deluge: Add option for web listening interface
Date: Sun, 13 Apr 2025 20:09:13 +0000
Message-ID: <398438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398438
X-GitHub-Login: dbrgn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add support for the `--interface` parameter for deluge-web.

(By default, it will always listen on the public interface 😱)

For reference, here's `deluge-web --help`:
```
# deluge-web --help
usage: .deluge-web-wrapped [-h] [-V] [-c <config>] [-l <logfile>] [-L <level>]
                           [--logrotate [<max-size>]] [-q] [--profile [<profile-file>]]
                           [-i <ip_address>] [-p <port>] [-b <path>] [--ssl] [--no-ssl]
                           [-P <pidfile>] [-d] [-U <user>] [-g <group>]

Starts the Deluge Web interface

Common Options:
  -h, --help                    Print this help message
  -V, --version                 Print version information
  -c, --config <config>         Set the config directory path
  -l, --logfile <logfile>       Output to specified logfile instead of stdout
  -L, --loglevel <level>        Set the log level (none, error, warning, info, debug)
  --logrotate [<max-size>]      Enable logfile rotation, with optional maximum logfile
                                  size, default: 2M (Logfile rotation count is 5)
  -q, --quiet                   Quieten logging output (Same as `--loglevel none`)
  --profile [<profile-file>]    Profile .deluge-web-wrapped with cProfile. Outputs to
                                  stdout unless a filename is specified

Web Server Options:
  -i, --interface <ip_address>  IP address for web server to listen on
  -p, --port <port>             Port for web server to listen on
  -b, --base <path>             Set the base path that the ui is running on
  --ssl                         Force the web server to use SSL
  --no-ssl                      Force the web server to disable SSL

Process Control Options:
  -P, --pidfile <pidfile>       Pidfile to store the process id
  -d, --do-not-daemonize        Do not daemonize (fork) this process
  -U, --user <user>             Change to this user on startup (Requires root)
  -g, --group <group>           Change to this group on startup (Requires root)
```
## Things done

I don't have that much NixOS experience, so I found this hard to test. I ended up building a qemu VM with NixOS and enabled the module for manual testing. This worked as intended, the service started listening on the configured interface.

The change is backwards compatible thanks to the default value.

The branch targets `release-24.11` because that's what I tested with. The same change should work on `master` as well (but I did not test it, when I tried some other packages failed to build).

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
- [ ] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [25.05 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) (or backporting [24.11](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2411.section.md) and [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) Release notes)
  - [x] (Module updates) Added a release notes entry if the change is significant
    -> Not a significant change, so no release notes needed
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/398438
base-commit: 925d65e4d0dcbf3ed487d085262e90c174f75f64
