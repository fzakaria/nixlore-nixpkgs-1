From: "phozzy" <phozzy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenTelemetry collector's Journald Receiver has not enough permissions
Date: Wed, 10 Jul 2024 09:16:10 +0000
Message-ID: <326067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326067
X-GitHub-Login: phozzy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm deploying a NixOS server using nixos-anywhere.
I want it to have an OpenTelemetry collector reading journald logs and sending them to Grafana Loki.
For that, I'm creating a Nix config with [OpenTelemetry service](https://mynixos.com/nixpkgs/options/services.opentelemetry-collector), where I'm specifying [pkgs.opentelemetry-collector-contrib](https://github.com/open-telemetry/opentelemetry-collector-contrib) as a [services.opentelemetry-collector.package](https://mynixos.com/nixpkgs/option/services.opentelemetry-collector.package).
Here is a part of OpenTelemetry config file:
```
receivers:
  journald:
    directory: /var/log/journal
    units:
      - ssh
```
and here is a part of Nix configuration file:
```
  # Enable OpenTelmetry Collector
  services.opentelemetry-collector = {
    enable = true;
    configFile = ./opentelemetry-collector.yaml;
    package = pkgs.opentelemetry-collector-contrib;
  };
```
After I deploy NixOS to the server, I see the following error in OpenTelemetry collector's log:
```
collector server run finished with error: cannot start pipelines: start stanza: journalctl command failed (exit status 1): No journal files were opened due to insufficient permissions.
Error: cannot start pipelines: start stanza: journalctl command failed (exit status 1): No journal files were opened due to insufficient permissions.
```
I believe, this can be solved by adding an extra capability for OpenTelemetry systemd dynamic user.

### Steps To Reproduce
Steps to reproduce the behaviour:
1. Create a configuration file for nixos-anywhere, that includes:
```
  # Enable OpenTelmetry Collector
  services.opentelemetry-collector = {
    enable = true;
    configFile = ./opentelemetry-collector.yaml;
    package = pkgs.opentelemetry-collector-contrib;
  };
```
2. Create a configuration file for OpenTelemetry collector, that includes:
```
receivers:
  journald:
    directory: /var/log/journal
    units:
      - ssh
```
3. Deploy NixOS to the server using:
```
nix run github:nix-community/nixos-anywhere --   --copy-host-keys   --flake .#<profile-name>   root@<server_ip_or_dns>
```
4. Check logs using:
```
journalctl -u opentelemetry-collector.service
```
### Expected behaviour
I expect the OpenTelemetry collector to read journald.

### Screenshots
No need for screenshots. Everything happens is text based.

### Additional context
I base my conclusion on the following:
https://0pointer.net/blog/dynamic-users-with-systemd.html
https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#CapabilityBoundingSet=
https://man7.org/linux/man-pages/man7/capabilities.7.html

### Notify maintainers
@bouk Could you please check it?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[root@nixos:~]# nix-shell -p nix-info --run "nix-info -m"
warning: Nix search path entry '/nix/var/nix/profiles/per-user/root/channels' does not exist, ignoring
these 16 paths will be fetched (53.11 MiB download, 242.07 MiB unpacked):
  /nix/store/l46fjkzva0bhvy9p2r7p4vi68kr7a1db-binutils-wrapper-2.41
  /nix/store/yjll8dlg38qdh9gw6bk8rsyq80jpfw3c-expand-response-params
  /nix/store/qcqmiq1mb3pkk2bxbj6d6gb2fk9knk8l-file-5.45
  /nix/store/zc0nsv23pakbafngjy32kvhfzb16as43-gcc-13.3.0
  /nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0
  /nix/store/4vgk1rlzdqjnpjicb5qcxjcd4spi7wyw-glibc-2.39-52-dev
  /nix/store/b8r00mlcw1zd8cx13466mcm6p9vrwn2v-gmp-6.3.0
  /nix/store/mzg9fi1jl69kvf979axsbfsi1wzay53c-gnu-config-2024-01-01
  /nix/store/18z454gyz0wpb641rw6gpqk0vi4wbxy6-gnumake-4.4.1
  /nix/store/kf0ymg90210qml1f0m6bxsxx3ld4mw9i-isl-0.20
  /nix/store/cb62dki23j0sss0di7f2ka0mvlwkzs0j-libmpc-1.3.1
  /nix/store/q9jim72sac8rdnhyxrf4z0qj9vc6446w-linux-headers-6.9
  /nix/store/cyzjdgdvk169sn93i3a42k98s520jh63-mpfr-4.2.1
  /nix/store/pdqndw2kgjv8l3kd5ii0c833jqmxdanq-patchelf-0.15.0                                                                                                                                                                                                                                                                                         /nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux                                                                                                                                                                                                                                                                                            /nix/store/zls41s2455b6pw5d35sslf6v3gvz9349-update-autotools-gnu-config-scripts-hook
copying path '/nix/store/mzg9fi1jl69kvf979axsbfsi1wzay53c-gnu-config-2024-01-01' from 'https://cache.nixos.org'...
copying path '/nix/store/yjll8dlg38qdh9gw6bk8rsyq80jpfw3c-expand-response-params' from 'https://cache.nixos.org'...
copying path '/nix/store/qcqmiq1mb3pkk2bxbj6d6gb2fk9knk8l-file-5.45' from 'https://cache.nixos.org'...
copying path '/nix/store/18z454gyz0wpb641rw6gpqk0vi4wbxy6-gnumake-4.4.1' from 'https://cache.nixos.org'...
copying path '/nix/store/q9jim72sac8rdnhyxrf4z0qj9vc6446w-linux-headers-6.9' from 'https://cache.nixos.org'...
copying path '/nix/store/pdqndw2kgjv8l3kd5ii0c833jqmxdanq-patchelf-0.15.0' from 'https://cache.nixos.org'...                                                                                                                                                                                                                                        copying path '/nix/store/b8r00mlcw1zd8cx13466mcm6p9vrwn2v-gmp-6.3.0' from 'https://cache.nixos.org'...                                                                                                                                                                                                                                              copying path '/nix/store/zls41s2455b6pw5d35sslf6v3gvz9349-update-autotools-gnu-config-scripts-hook' from 'https://cache.nixos.org'...
copying path '/nix/store/kf0ymg90210qml1f0m6bxsxx3ld4mw9i-isl-0.20' from 'https://cache.nixos.org'...
copying path '/nix/store/cyzjdgdvk169sn93i3a42k98s520jh63-mpfr-4.2.1' from 'https://cache.nixos.org'...
copying path '/nix/store/cb62dki23j0sss0di7f2ka0mvlwkzs0j-libmpc-1.3.1' from 'https://cache.nixos.org'...
copying path '/nix/store/4vgk1rlzdqjnpjicb5qcxjcd4spi7wyw-glibc-2.39-52-dev' from 'https://cache.nixos.org'...
copying path '/nix/store/l46fjkzva0bhvy9p2r7p4vi68kr7a1db-binutils-wrapper-2.41' from 'https://cache.nixos.org'...
copying path '/nix/store/zc0nsv23pakbafngjy32kvhfzb16as43-gcc-13.3.0' from 'https://cache.nixos.org'...                                                                                                                                                                                                                                             copying path '/nix/store/mpm3i0sbqc9svfch6a17179fs64dz2kv-gcc-wrapper-13.3.0' from 'https://cache.nixos.org'...                                                                                                                                                                                                                                     copying path '/nix/store/d3dzfy4amjl826fb8j00qp1d9887h7hm-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.35, NixOS, 24.11 (Vicuna), 24.11.20240626.b3f3c1b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.3`
 - nixpkgs: `/nix/store/m49wp6rq68wsc5nx62618lvrxk6bvgrv-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/326067
