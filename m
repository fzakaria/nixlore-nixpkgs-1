From: "norpol" <norpol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] stalwart-mail: Fix spam-filter missing from `/etc`
Date: Sun, 06 Jul 2025 10:46:58 +0000
Message-ID: <422909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422909
X-GitHub-Login: norpol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done

* [x] add norpol to nixpkgs maintainers
* [x] chore work with nixpkgs style preferences in other sub packages
* [x] The current nix unstable package doesn't contain the `spamfilter.toml` anylonger. This pull requests packages the spam-filter as an additional package.
```
$ find /nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/
/nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/
/nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/bin
/nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/bin/stalwart-cli
/nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/bin/stalwart
/nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/lib
/nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/lib/systemd
/nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/lib/systemd/system
/nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/lib/systemd/system/stalwart-mail.service
/nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/etc
/nix/store/jwznrq528mx0z844ka6j4rfqk5bhj463-stalwart-mail-0.12.4/etc/stalwart
```
Note: Stalwart will still download additional data through the `spam-filter.toml`. I don't think this has changed across the releases. I don't see that the ASN IPs, geolite, domains_mx, free_email_providers, ... are feasible to package into nixpkgs. So I'm not even sure whether it is advisable to not pull the spam-filters automatically from GitHub as well (so staying with the upstream config).

Also I'm unsure whether the auto-update flag has only an impact on the filter rules or also the http URLs downloaded through the filters.
```
$ grep 'https://'  /nix/store/ij1msx3awgpajyk4ci3zws3pyyixawkf-spam-filter-2.0.3/spam-filter.toml
asn = [ "https://cdn.jsdelivr.net/npm/@ip-location-db/asn/asn-ipv4.csv",
        "https://cdn.jsdelivr.net/npm/@ip-location-db/asn/asn-ipv6.csv" ]
geo = [ "https://cdn.jsdelivr.net/npm/@ip-location-db/geolite2-geo-whois-asn-country/geolite2-geo-whois-asn-country-ipv4.csv",
        "https://cdn.jsdelivr.net/npm/@ip-location-db/geolite2-geo-whois-asn-country/geolite2-geo-whois-asn-country-ipv4.csv" ]
url = "https://openphish.com/feed.txt"
url = "https://disposable.github.io/disposable-email-domains/domains_mx.txt"
url = "https://gist.githubusercontent.com/okutbay/5b4974b70673dfdcc21c517632c1f984/raw/993a35930a8d24a1faab1b988d19d38d92afbba4/free_email_provider_domains.txt"
```
built generates the same result
```
sha256sum /nix/store/ij1msx3awgpajyk4ci3zws3pyyixawkf-spam-filter-2.0.3/spam-filter.toml <(curl -qs -L -o - https://github.com/stalwartlabs/spam-filter/releases/download/v2.0.3/spam-filter.toml)
1b614bc004284116f6c98b5dfb2ce663872b5f60a0a8782c06ded9dcf3da2cd2  /nix/store/ij1msx3awgpajyk4ci3zws3pyyixawkf-spam-filter-2.0.3/spam-filter.toml
1b614bc004284116f6c98b5dfb2ce663872b5f60a0a8782c06ded9dcf3da2cd2  /proc/self/fd/11
```
*

- Built on platform(s)
  - [ ] x86_64-linux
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
- [Nixpkgs 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/doc/manual/release-notes/rl-2505.section.md) Nixpkgs Release notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
- [NixOS 25.11 Release Notes](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2511.section.md) (or backporting [25.05](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2505.section.md) NixOS Release notes)
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md), [pkgs/README.md](https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md), [maintainers/README.md](https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md) and other contributing documentation in corresponding paths.

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/422909
base-commit: 28a37dfa54a559ada54da91ee36010c51485c5b1
