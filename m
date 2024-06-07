From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecation of `buildGoPackage`
Date: Fri, 07 Jun 2024 19:15:12 +0000
Message-ID: <318069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318069
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Go modules, released 6y ago, are now widely adopted in the ecosystem. Most remaining (~30) packages in nixpkgs using `buildGoPackage` weren't touched in years. I think most of these can be easily migrated to modules by adding the mod file downstream (or should be removed anyway as they are/their upstream is unmaintained).

## Pase 1: Migrate remaining packages using `buildGoPackage`

- [x] [allmark](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/allmark/default.nix) - https://github.com/NixOS/nixpkgs/pull/318220
- [x] [assetfinder](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/as/assetfinder/package.nix) - https://github.com/NixOS/nixpkgs/pull/318089
- [x] [aws-assume-role](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/aws-assume-role/default.nix) - https://github.com/NixOS/nixpkgs/pull/318091
- [x] [aws-env](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/admin/aws-env/default.nix) - https://github.com/NixOS/nixpkgs/pull/318967
- [x] [consul-alerts](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/monitoring/consul-alerts/default.nix) - https://github.com/NixOS/nixpkgs/pull/318257
- [x] [containerpilot](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/containerpilot/default.nix) - https://github.com/NixOS/nixpkgs/pull/318571
- [x] [coyim](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/instant-messengers/coyim/default.nix) - https://github.com/NixOS/nixpkgs/pull/318581
- [x] [dep2nix](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/dep2nix/default.nix) - https://github.com/NixOS/nixpkgs/pull/318607
- [x] [(docker-)distribution](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker/distribution.nix) - https://github.com/NixOS/nixpkgs/pull/280911
- [x] [docker](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/virtualization/docker/default.nix) - https://github.com/NixOS/nixpkgs/pull/318922
- [x] [docopts](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/misc/docopts/default.nix) - https://github.com/NixOS/nixpkgs/pull/318612
- [x] [glock](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/glock/default.nix) - https://github.com/NixOS/nixpkgs/pull/318572
- [x] [go-symbols](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/go-symbols/default.nix) - https://github.com/NixOS/nixpkgs/pull/318272
- [x] [govers](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/govers/default.nix) - https://github.com/NixOS/nixpkgs/pull/318229
- [x] [grafana-reporter](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/monitoring/grafana-reporter/default.nix) - https://github.com/NixOS/nixpkgs/pull/318613
- [x] [guardian-agent](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/guardian-agent/default.nix) - https://github.com/NixOS/nixpkgs/pull/318616
- [x] [kontemplate](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/kontemplate/default.nix) - https://github.com/NixOS/nixpkgs/pull/318627
- [x] [librarian-puppet-go](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/librarian-puppet-go/default.nix) - https://github.com/NixOS/nixpkgs/pull/318787
- [x] [mailhog](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/mail/mailhog/default.nix) - https://github.com/NixOS/nixpkgs/pull/318254
- [x] [nex](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/parsing/nex/default.nix) - https://github.com/NixOS/nixpkgs/pull/318094
- [x] [notary](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/notary/default.nix) - https://github.com/NixOS/nixpkgs/pull/318718
- [x] [prometheus-dovecot-exporter](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/monitoring/prometheus/dovecot-exporter.nix) - https://github.com/NixOS/nixpkgs/pull/318846
- [x] [prometheus-minio-exporter](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/monitoring/prometheus/minio-exporter/default.nix) - https://github.com/NixOS/nixpkgs/pull/318841
- [x] [prometheus-surfboard-exporter](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/monitoring/prometheus/surfboard-exporter.nix) - https://github.com/NixOS/nixpkgs/pull/318268
- [x] [protoc-gen-twirp](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/protoc-gen-twirp/default.nix) - https://github.com/NixOS/nixpkgs/pull/318255
- [x] [simplehttp2server](https://github.com/NixOS/nixpkgs/blob/master/pkgs/servers/simplehttp2server/default.nix) - https://github.com/NixOS/nixpkgs/pull/318095
- [x] [snicat](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/sn/snicat/package.nix) - https://github.com/NixOS/nixpkgs/pull/318084
- [x] [ssm-session-manager-plugin](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/ssm-session-manager-plugin/default.nix) - https://github.com/NixOS/nixpkgs/pull/318850
- [x] [syncthing-tray](https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/misc/syncthing-tray/default.nix) - https://github.com/NixOS/nixpkgs/pull/318563
- [x] [tmsu](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/filesystems/tmsu/default.nix) - https://github.com/NixOS/nixpkgs/pull/318316
- [x] [upower-notify](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/upower-notify/default.nix) - https://github.com/NixOS/nixpkgs/pull/318082
- [x] [vndr](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/tools/vndr/default.nix) - https://github.com/NixOS/nixpkgs/pull/318798
- [x] [xmonad-log](https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/misc/xmonad-log/default.nix) - https://github.com/NixOS/nixpkgs/pull/318266

## Pase 2: Mark `buildGoPackage` as deprecated

- [x] https://github.com/NixOS/nixpkgs/pull/328876

## Phase 3: Remove `buildGoPackage`

This will be done after the 24.10 branch-off.

- [x] https://github.com/NixOS/nixpkgs/pull/349478

---
GitHub: https://github.com/NixOS/nixpkgs/issues/318069
