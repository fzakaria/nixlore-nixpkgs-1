From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking issue: add systemd slices for related services
Date: Tue, 09 Jan 2024 22:48:03 +0000
Message-ID: <279915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279915
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'd like to start organizing some of the nixos services into systemd slices.

According to the [`systemd.slice` docs](https://www.freedesktop.org/software/systemd/man/latest/systemd.slice.html), *A slice unit is a concept for hierarchically managing resources of a group of processes*. There are quite a few modules that split up their services into several systemd units, which I think makes sense to collect into a slice.

Some of the benefits of creating such slices would be:

- Easier for the user to configure resource limits for a system of services, e.g. nix hydra or prometheus with exporters.
- Cleaner and more organized output of `systemctl status`, indenting slice contents in subtrees
- Possibility to view interlaced logs from all units, using `journalctl -u <slicename>.slice`
- Easily declare dependencies for all units (e.g. when all workers of a service depend on something like postgres)

As a side note, I also think most slices should be prefixed with `system-` if there's not a good reason not to. *By default, service and scope units are placed in `system.slice`*. This would be in contrast to something like how php-fpm is currently put in a top-level slice (planning to move this as part of this tracking issue).

## TODO

- [ ] `hardware/video/nvidia.nix`
- [x] `services/backup/bacula.nix`
- [x] `services/continuous-integration/hydra`
- [ ] `services/desktops/cpupower-gui.nix`
- [ ] `services/games/armagenatronad`
- [ ] `services/mail/sympa.nix`
- [ ] `services/misc/forgejo.nix`
- [x] `services/misc/gitlab.nix`
- [ ] `services/misc/guix/default.nix`
- [ ] `services/misc/lifecycled.nix`
- [x] `services/misc/paperless.nix` (#341278)
- [ ] `services/misc/sourcehut/default.nix`
- [x] `services/matrix/synapse.nix`
- [ ] `services/monitoring/cockpit.nix`
- [x] `services/monitoring/graphite.nix`
- [ ] `services/monitoring/prometheus` and `services/monitoring/prometheus/exporters`
- [x] `services/monitoring/ups.nix`
- [ ] `services/networking/consul.nix`
- [ ] `services/networking/cgit.nix`
- [ ] `services/networking/jibri/default.nix`
- [ ] `services/networking/kea.nix`
- [ ] `services/networking/networkmanager.nix`
- [ ] `services/networking/nncp.nix`
- [ ] `services/networking/nsd.nix`
- [ ] `services/networking/openvpn.nix`
- [ ] `services/networking/softether.nix`
- [ ] `services/networking/spiped.nix`
- [ ] `services/networking/supplicant.nix`
- [ ] `services/networking/tailscale.nix`
- [ ] `services/networking/vdirsyncer.nix`
- [ ] `services/networking/websockify.nix`
- [ ] `services/networking/wg-quick.nix`
- [ ] `services/networking/wireguard.nix`
- [ ] `services/networking/zeronsd.nix`
- [ ] `services/network-filesystems/moosefs.nix`
- [x] `services/network-filesystems/samba.nix` (#279917)
- [ ] `services/network-filesystems/tahoe.nix`
- [ ] `services/network-filesystems/xtreemfs.nix`
- [x] `services/security/clamav.nix`
- [ ] `services/security/esdm.nix`
- [ ] `services/security/kanidm.nix`
- [ ] `services/security/shibboleth-sp.nix`
- [ ] `services/system/cloud-init.nix`
- [ ] `services/system/kerberos/heimdal.nix`
- [x] `services/web-servers/phpfpm`, prefix slice with `system-`
- [ ] `tasks/filesystems/zfs.nix`
- [ ] `virtualisation/digital-ocean-config.nix`
- [ ] `virtualisation/libvirtd.nix`
- [ ] `virtualisation/parallels-guest.nix`
- [ ] `virtualisation/vmware-host.nix`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/279915
