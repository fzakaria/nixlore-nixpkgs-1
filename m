From: "Alejandro Sanchez Medina" <alejandrosanchzmedina@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] 23.11 release notes: introduce release notes generator script
Date: Fri, 20 Oct 2023 13:05:33 +0000
Message-ID: <262296.patch.d80313edee3e@nixpkgs.nixlore.dev>
In-Reply-To: <262296@nixpkgs.nixlore.dev>
References: <262296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262296/commits/d80313edee3eed1fd0b96c3c5e3ae004ef27dea0
X-GitHub-Login: alejandrosame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../rl-2311/sections/highlights/foundation.md |  1 +
 .../rl-2311/sections/highlights/hostapd.md    |  1 +
 .../rl-2311/sections/highlights/lxd.md        |  1 +
 .../sections/highlights/nixos-rebuild.md      |  1 +
 .../rl-2311/sections/highlights/rocm.md       |  2 +
 .../rl-2311/sections/highlights/sudo-rs.md    |  9 ++
 .../rl-2311/sections/highlights/systemd.md    |  5 ++
 .../rl-2311/sections/highlights/users.md      |  4 +
 .../incompatibilities/aseprite-unfree.md      |  1 +
 .../sections/incompatibilities/baloo.md       |  1 +
 .../boot_loader_raspberrypi.md                |  1 +
 .../buildvimpluginfrom2nix.md                 |  2 +
 .../sections/incompatibilities/clang-ocl.md   |  6 ++
 .../sections/incompatibilities/clonehero.md   |  1 +
 .../incompatibilities/cloud-sql-proxy1.md     |  1 +
 .../incompatibilities/cloud-sql-proxy2.md     |  1 +
 .../sections/incompatibilities/consul.md      |  1 +
 .../sections/incompatibilities/dagger.md      |  1 +
 .../incompatibilities/emacs-macport.md        |  1 +
 .../sections/incompatibilities/emacs29.md     |  1 +
 .../sections/incompatibilities/etcd.md        |  1 +
 .../sections/incompatibilities/getent.md      |  1 +
 .../sections/incompatibilities/gitlab.md      |  1 +
 .../sections/incompatibilities/go-ethereum.md |  1 +
 .../graalcepackages_graalpy.md                |  1 +
 .../sections/incompatibilities/graalvm-ce.md  |  1 +
 .../sections/incompatibilities/hail.md        |  1 +
 .../incompatibilities/hashedpassword.md       |  1 +
 .../incompatibilities/haskellpackages.md      |  1 +
 .../sections/incompatibilities/himalaya.md    |  1 +
 .../rl-2311/sections/incompatibilities/hip.md |  1 +
 .../incompatibilities/html-proofer.md         |  1 +
 .../sections/incompatibilities/isc-dhcp.md    |  1 +
 .../sections/incompatibilities/jack_.md       |  1 +
 .../sections/incompatibilities/kops.md        |  1 +
 .../sections/incompatibilities/kratos.md      |  1 +
 .../lib_attrsets_foldlattrs.md                |  1 +
 .../incompatibilities/lib_lists_foldl'.md     |  2 +
 .../incompatibilities/llvmpackages_rocm.md    |  1 +
 .../sections/incompatibilities/mariadb.md     |  1 +
 .../incompatibilities/matrix-synapse.md       |  6 ++
 .../rl-2311/sections/incompatibilities/mu.md  |  1 +
 .../sections/incompatibilities/nano.md        |  1 +
 .../sections/incompatibilities/netbox.md      |  1 +
 .../network-online_target.md                  |  2 +
 ...tworking_networkmanager_firewallbackend.md |  1 +
 .../incompatibilities/nix-prefetch-git.md     |  1 +
 .../incompatibilities/nixpkgs_config.md       |  1 +
 .../incompatibilities/noto-fonts-emoji.md     |  2 +
 .../sections/incompatibilities/null.md        |  1 +
 .../sections/incompatibilities/odoo.md        |  1 +
 .../sections/incompatibilities/pash.md        |  1 +
 .../sections/incompatibilities/pass.md        |  1 +
 .../sections/incompatibilities/pharo.md       |  1 +
 .../sections/incompatibilities/php-default.md |  1 +
 .../sections/incompatibilities/php80.md       |  1 +
 .../sections/incompatibilities/pict-rs.md     |  1 +
 .../incompatibilities/programs_nano_nanorc.md |  1 +
 .../prometheus-unbound-exporter.md            |  2 +
 .../python3_pkgs_fetchpypi.md                 |  1 +
 .../incompatibilities/python3_pkgs_sequoia.md |  1 +
 .../sections/incompatibilities/rome.md        |  1 +
 .../security_sudo_extrarules.md               |  4 +
 .../service_borgmatic_settings_location.md    |  1 +
 .../services_ananicy_extrarules.md            |  1 +
 .../services_caddy_enablereload.md            |  1 +
 .../incompatibilities/services_ddclient.md    |  1 +
 .../incompatibilities/services_hostapd.md     |  5 ++
 .../incompatibilities/services_keyd.md        |  1 +
 .../incompatibilities/services_knot.md        |  1 +
 .../services_lemmy_settings_federation.md     |  1 +
 .../services_mtr-exporter_target.md           |  1 +
 ...tworking_networkmanager_enablefccunlock.md |  1 +
 .../services_nextcloud_phpoptions.md          | 15 ++++
 .../services_outline_sequelizearguments.md    |  1 +
 .../services_vaultwarden_config.md            |  1 +
 .../incompatibilities/services_xserver_xkb.md |  1 +
 .../incompatibilities/spamassassin.md         |  1 +
 .../incompatibilities/stateversion.md         |  1 +
 .../incompatibilities/systemd-growfs.md       |  1 +
 .../incompatibilities/systemd-makefs.md       |  1 +
 .../sections/incompatibilities/systemd-run.md |  1 +
 .../sections/incompatibilities/util-linux.md  |  1 +
 .../sections/incompatibilities/varnish.md     |  1 +
 .../sections/incompatibilities/vlock.md       |  1 +
 .../sections/incompatibilities/woodpecker-.md |  1 +
 .../incompatibilities/writetextfile.md        |  1 +
 .../rl-2311/sections/new-services/acme-dns.md |  1 +
 .../new-services/anuko-time-tracker.md        |  1 +
 .../sections/new-services/apache-guacamole.md |  1 +
 .../sections/new-services/audiobookshelf.md   |  1 +
 .../new-services/avoid-merge-conflict.md      |  1 +
 .../rl-2311/sections/new-services/castopod.md |  1 +
 .../rl-2311/sections/new-services/ebusd.md    |  1 +
 .../sections/new-services/eris-server.md      |  1 +
 .../rl-2311/sections/new-services/ferretdb.md |  1 +
 .../rl-2311/sections/new-services/frp.md      |  1 +
 .../sections/new-services/gotosocial.md       |  1 +
 .../sections/new-services/hddfancontrol.md    |  1 +
 .../rl-2311/sections/new-services/honk.md     |  2 +
 .../sections/new-services/infiniband.md       |  1 +
 .../rl-2311/sections/new-services/jool.md     |  1 +
 .../rl-2311/sections/new-services/librenms.md |  1 +
 .../sections/new-services/mautrix-whatsapp.md |  1 +
 .../rl-2311/sections/new-services/mchprs.md   |  1 +
 .../sections/new-services/mobilizon.md        |  1 +
 .../sections/new-services/netclient.md        |  1 +
 .../rl-2311/sections/new-services/nncp.md     |  1 +
 .../sections/new-services/ns-usbloader.md     |  1 +
 .../rl-2311/sections/new-services/osquery.md  |  1 +
 .../sections/new-services/pgbouncer.md        |  1 +
 .../new-services/prometheus-mysql-exporter.md |  1 +
 .../rl-2311/sections/new-services/river.md    |  1 +
 .../sections/new-services/sitespeed-io.md     |  1 +
 .../sections/new-services/stalwart-mail.md    |  1 +
 .../new-services/systemd-sysupdate.md         |  1 +
 .../rl-2311/sections/new-services/trunk-ng.md |  1 +
 .../sections/new-services/trust-dns.md        |  1 +
 .../sections/new-services/tuxedo-rs.md        |  1 +
 .../sections/new-services/typesense.md        |  1 +
 .../rl-2311/sections/new-services/wayfire.md  |  1 +
 .../rl-2311/sections/new-services/zitadel.md  |  1 +
 .../sections/nixpkgs-internals/django.md      | 11 +++
 .../sections/nixpkgs-internals/electron.md    |  1 +
 .../sections/nixpkgs-internals/extend.md      |  1 +
 .../python3_pkgs_flitbuildhook.md             |  1 +
 .../nixpkgs-internals/qemu-vm_nix1.md         | 11 +++
 .../nixpkgs-internals/qemu-vm_nix2.md         |  5 ++
 .../sections/nixpkgs-internals/teleport.md    |  1 +
 .../sections/nixpkgs-internals/unpackphase.md |  1 +
 .../sections/other-changes/ankisyncd.md       |  3 +
 .../other-changes/boot_bcache_enable.md       |  1 +
 .../boot_initrd_network_udhcp_enable.md       |  1 +
 .../sections/other-changes/buildgomodule.md   |  1 +
 .../rl-2311/sections/other-changes/cawbird.md |  1 +
 .../sections/other-changes/cinnamon.md        |  1 +
 .../sections/other-changes/desktops.md        |  9 ++
 .../rl-2311/sections/other-changes/docbook.md |  1 +
 .../other-changes/dockertools_buildimage.md   |  1 +
 .../sections/other-changes/externalplugins.md | 17 ++++
 .../sections/other-changes/fontconfig.md      |  1 +
 .../sections/other-changes/fonts_fonts.md     |  1 +
 .../rl-2311/sections/other-changes/fusuma.md  |  1 +
 .../sections/other-changes/hardware_nvidia.md |  1 +
 .../rl-2311/sections/other-changes/jq.md      |  1 +
 .../rl-2311/sections/other-changes/mariadb.md |  1 +
 .../sections/other-changes/mattermost.md      |  4 +
 .../other-changes/networking_nftables1.md     |  2 +
 .../other-changes/networking_nftables2.md     |  2 +
 .../sections/other-changes/opensnitch.md      |  1 +
 .../other-changes/pkgs_nextcloud27.md         |  5 ++
 .../sections/other-changes/pkgs_openvpn3.md   |  1 +
 .../sections/other-changes/programs_gnupg.md  |  1 +
 .../programs_gnupg_agent_pinentryflavor.md    |  1 +
 .../sections/other-changes/security_acme.md   |  1 +
 .../sections/other-changes/security_sudo.md   |  5 ++
 .../other-changes/services_calibre-server.md  |  1 +
 .../other-changes/services_fail2ban_jails.md  |  1 +
 .../other-changes/services_github-runner.md   |  1 +
 .../other-changes/services_influxdb2.md       |  1 +
 .../other-changes/services_matrix-synapse.md  |  1 +
 .../sections/other-changes/services_mbpfan.md |  1 +
 .../sections/other-changes/services_nginx.md  |  1 +
 .../services_prometheus_exporters1.md         |  1 +
 .../services_prometheus_exporters2.md         |  1 +
 .../other-changes/services_restic_backups.md  |  1 +
 .../sections/other-changes/services_searx.md  |  1 +
 .../sections/other-changes/suricata.md        |  1 +
 .../other-changes/virtualisation_vlans.md     |  1 +
 .../sections/other-changes/wraphelm.md        |  1 +
 .../rl-2311/utils/generate-release-notes.nix  | 86 +++++++++++++++++++
 .../rl-2311/utils/meta/default.nix            | 31 +++++++
 .../rl-2311/utils/meta/highlights.nix         | 10 +++
 .../rl-2311/utils/meta/incompatibilities.nix  | 81 +++++++++++++++++
 .../rl-2311/utils/meta/new-services.nix       | 37 ++++++++
 .../rl-2311/utils/meta/nixpkgs-internals.nix  | 10 +++
 .../rl-2311/utils/meta/other-changes.nix      | 42 +++++++++
 177 files changed, 583 insertions(+)
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/highlights/foundation.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/highlights/hostapd.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/highlights/lxd.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/highlights/nixos-rebuild.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/highlights/rocm.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/highlights/sudo-rs.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/highlights/systemd.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/highlights/users.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/aseprite-unfree.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/baloo.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/boot_loader_raspberrypi.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/buildvimpluginfrom2nix.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/clang-ocl.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/clonehero.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/cloud-sql-proxy1.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/cloud-sql-proxy2.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/consul.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/dagger.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/emacs-macport.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/emacs29.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/etcd.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/getent.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/gitlab.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/go-ethereum.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/graalcepackages_graalpy.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/graalvm-ce.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hail.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hashedpassword.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/haskellpackages.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/himalaya.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hip.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/html-proofer.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/isc-dhcp.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/jack_.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/kops.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/kratos.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/lib_attrsets_foldlattrs.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/lib_lists_foldl'.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/llvmpackages_rocm.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/mariadb.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/matrix-synapse.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/mu.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nano.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/netbox.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/network-online_target.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/networking_networkmanager_firewallbackend.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nix-prefetch-git.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nixpkgs_config.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/noto-fonts-emoji.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/null.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/odoo.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pash.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pass.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pharo.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/php-default.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/php80.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pict-rs.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/programs_nano_nanorc.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/prometheus-unbound-exporter.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/python3_pkgs_fetchpypi.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/python3_pkgs_sequoia.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/rome.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/security_sudo_extrarules.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/service_borgmatic_settings_location.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_ananicy_extrarules.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_caddy_enablereload.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_ddclient.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_hostapd.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_keyd.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_knot.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_lemmy_settings_federation.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_mtr-exporter_target.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_networking_networkmanager_enablefccunlock.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_nextcloud_phpoptions.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_outline_sequelizearguments.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_vaultwarden_config.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_xserver_xkb.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/spamassassin.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/stateversion.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-growfs.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-makefs.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-run.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/util-linux.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/varnish.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/vlock.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/woodpecker-.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/writetextfile.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/acme-dns.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/anuko-time-tracker.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/apache-guacamole.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/audiobookshelf.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/avoid-merge-conflict.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/castopod.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/ebusd.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/eris-server.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/ferretdb.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/frp.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/gotosocial.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/hddfancontrol.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/honk.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/infiniband.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/jool.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/librenms.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/mautrix-whatsapp.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/mchprs.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/mobilizon.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/netclient.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/nncp.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/ns-usbloader.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/osquery.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/pgbouncer.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/prometheus-mysql-exporter.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/river.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/sitespeed-io.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/stalwart-mail.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/systemd-sysupdate.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/trunk-ng.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/trust-dns.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/tuxedo-rs.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/typesense.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/wayfire.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/new-services/zitadel.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/django.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/electron.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/extend.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/python3_pkgs_flitbuildhook.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/qemu-vm_nix1.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/qemu-vm_nix2.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/teleport.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/unpackphase.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/ankisyncd.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/boot_bcache_enable.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/boot_initrd_network_udhcp_enable.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/buildgomodule.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/cawbird.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/cinnamon.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/desktops.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/docbook.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/dockertools_buildimage.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/externalplugins.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fontconfig.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fonts_fonts.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fusuma.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/hardware_nvidia.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/jq.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/mariadb.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/mattermost.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/networking_nftables1.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/networking_nftables2.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/opensnitch.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/pkgs_nextcloud27.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/pkgs_openvpn3.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/programs_gnupg.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/programs_gnupg_agent_pinentryflavor.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/security_acme.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/security_sudo.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_calibre-server.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_fail2ban_jails.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_github-runner.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_influxdb2.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_matrix-synapse.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_mbpfan.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_nginx.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_prometheus_exporters1.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_prometheus_exporters2.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_restic_backups.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_searx.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/suricata.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/virtualisation_vlans.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/sections/other-changes/wraphelm.md
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/utils/generate-release-notes.nix
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/utils/meta/default.nix
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/utils/meta/highlights.nix
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/utils/meta/incompatibilities.nix
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/utils/meta/new-services.nix
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/utils/meta/nixpkgs-internals.nix
 create mode 100644 nixos/doc/manual/release-notes/rl-2311/utils/meta/other-changes.nix

diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/highlights/foundation.md b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/foundation.md
new file mode 100644
index 000000000000..34450369a457
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/foundation.md
@@ -0,0 +1 @@
+- FoundationDB now defaults to major version 7.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/highlights/hostapd.md b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/hostapd.md
new file mode 100644
index 000000000000..fa3d763782f3
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/hostapd.md
@@ -0,0 +1 @@
+- Support for WiFi6 (IEEE 802.11ax) and WPA3-SAE-PK was enabled in the `hostapd` package, along with a significant rework of the hostapd module.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/highlights/lxd.md b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/lxd.md
new file mode 100644
index 000000000000..be90bbb52439
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/lxd.md
@@ -0,0 +1 @@
+- LXD now supports virtual machine instances to complement the existing container support
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/highlights/nixos-rebuild.md b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/nixos-rebuild.md
new file mode 100644
index 000000000000..d2611daadbf7
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/nixos-rebuild.md
@@ -0,0 +1 @@
+- The `nixos-rebuild` command has been given a `list-generations` subcommand. See `man nixos-rebuild` for more details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/highlights/rocm.md b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/rocm.md
new file mode 100644
index 000000000000..c1c877534f7f
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/rocm.md
@@ -0,0 +1,2 @@
+- All [ROCm](https://rocm.docs.amd.com/en/latest/) packages have been updated to 5.7.0.
+  - [ROCm](https://rocm.docs.amd.com/en/latest/) package attribute sets are versioned: `rocmPackages` -> `rocmPackages_5`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/highlights/sudo-rs.md b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/sudo-rs.md
new file mode 100644
index 000000000000..e078d844ae02
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/sudo-rs.md
@@ -0,0 +1,9 @@
+- [`sudo-rs`], a reimplementation of `sudo` in Rust, is now supported.
+  An experimental new module `security.sudo-rs` was added.
+  Switching to it (via `security.sudo.enable = false; security.sudo-rs.enable = true;`) introduces
+  slight changes in sudo behaviour, due to `sudo-rs`' current limitations:
+  - terminfo-related environment variables aren't preserved for `root` and `wheel`;
+  - `root` and `wheel` are not given the ability to set (or preserve)
+    arbitrary environment variables.
+
+[`sudo-rs`]: https://github.com/memorysafety/sudo-rs/
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/highlights/systemd.md b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/systemd.md
new file mode 100644
index 000000000000..91eb7bfe5486
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/systemd.md
@@ -0,0 +1,5 @@
+- [systemd](https://systemd.io) has been updated from v253 to v254, see [the release notes](https://github.com/systemd/systemd/blob/v254/NEWS#L3-L659) for more information on the changes.
+    - `boot.resumeDevice` **must be specified** when hibernating if not in EFI mode.
+    - systemd may warn your system about the permissions of your ESP partition (often `/boot`), this warning can be ignored for now, we are looking
+      into a satisfying solution regarding this problem.
+    - Updating with `nixos-rebuild boot` and rebooting is recommended, since in some rare cases the `nixos-rebuild switch` into the new generation on a live system might fail due to missing mount units.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/highlights/users.md b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/users.md
new file mode 100644
index 000000000000..2d5cc7075635
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/highlights/users.md
@@ -0,0 +1,4 @@
+- If the user has a custom shell enabled via `users.users.${USERNAME}.shell = ${CUSTOMSHELL}`, the
+  assertion will require them to also set `programs.${CUSTOMSHELL}.enable =
+  true`. This is generally safe behavior, but for anyone needing to opt out from
+  the check `users.users.${USERNAME}.ignoreShellProgramCheck = true` will do the job.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/aseprite-unfree.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/aseprite-unfree.md
new file mode 100644
index 000000000000..6fa70513bb46
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/aseprite-unfree.md
@@ -0,0 +1 @@
+- The `aseprite-unfree` package has been upgraded from 1.2.16.3 to 1.2.40. The free version of aseprite has been dropped because it is EOL and the package attribute now points to the unfree version. A maintained fork of the last free version of Aseprite, named 'LibreSprite', is available in the `libresprite` package.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/baloo.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/baloo.md
new file mode 100644
index 000000000000..e6332c9ee263
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/baloo.md
@@ -0,0 +1 @@
+- `baloo`, the file indexer/search engine used by KDE now has a patch to prevent files from constantly being reindexed when the device ids of the their underlying storage changes. This happens frequently when using btrfs or LVM. The patch has not yet been accepted upstream but it provides a significantly improved experience. When upgrading, reset baloo to get a clean index: `balooctl disable ; balooctl purge ; balooctl enable`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/boot_loader_raspberrypi.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/boot_loader_raspberrypi.md
new file mode 100644
index 000000000000..05d1502a9746
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/boot_loader_raspberrypi.md
@@ -0,0 +1 @@
+- The `boot.loader.raspberryPi` options have been marked deprecated, with intent for removal for NixOS 24.11. They had a limited use-case, and do not work like people expect. They required either very old installs ([before mid-2019](https://github.com/NixOS/nixpkgs/pull/62462)) or customized builds out of scope of the standard and generic AArch64 support. That option set never supported the Raspberry Pi 4 family of devices.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/buildvimpluginfrom2nix.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/buildvimpluginfrom2nix.md
new file mode 100644
index 000000000000..e78a9470f667
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/buildvimpluginfrom2nix.md
@@ -0,0 +1,2 @@
+- `buildVimPluginFrom2Nix` has been renamed to `buildVimPlugin`, which now
+  now skips `configurePhase` and `buildPhase`
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/clang-ocl.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/clang-ocl.md
new file mode 100644
index 000000000000..dc51e9a484d5
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/clang-ocl.md
@@ -0,0 +1,6 @@
+- `clang-ocl`, `clr`, `composable_kernel`, `hipblas`, `hipcc`, `hip-common`, `hipcub`,
+  `hipfft`, `hipfort`, `hipify`, `hipsolver`, `hipsparse`, `migraphx`, `miopen`, `miopengemm`,
+  `rccl`, `rdc`, `rocalution`, `rocblas`, `rocdgbapi`, `rocfft`, `rocgdb`, `rocm-cmake`,
+  `rocm-comgr`, `rocm-core`, `rocm-device-libs`, `rocminfo`, `rocmlir`, `rocm-runtime`,
+  `rocm-smi`, `rocm-thunk`, `rocprim`, `rocprofiler`, `rocrand`, `rocr-debug-agent`,
+  `rocsolver`, `rocsparse`, `rocthrust`, `roctracer`, `rocwmma`, and `tensile` have been moved to `rocmPackages`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/clonehero.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/clonehero.md
new file mode 100644
index 000000000000..9fab7af163aa
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/clonehero.md
@@ -0,0 +1 @@
+- The latest version of `clonehero` now stores custom content in `~/.clonehero`. See the [migration instructions](https://clonehero.net/2022/11/29/v23-to-v1-migration-instructions.html). Typically, these content files would exist along side the binary, but the previous build used a wrapper script that would store them in `~/.config/unity3d/srylain Inc_/Clone Hero`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/cloud-sql-proxy1.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/cloud-sql-proxy1.md
new file mode 100644
index 000000000000..65145b59fe25
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/cloud-sql-proxy1.md
@@ -0,0 +1 @@
+- The binary of the package `cloud-sql-proxy` has changed from `cloud_sql_proxy` to `cloud-sql-proxy`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/cloud-sql-proxy2.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/cloud-sql-proxy2.md
new file mode 100644
index 000000000000..c5615600ee13
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/cloud-sql-proxy2.md
@@ -0,0 +1 @@
+- Package `cloud-sql-proxy` was renamed to `google-cloud-sql-proxy` as it cannot be used with other cloud providers.;
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/consul.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/consul.md
new file mode 100644
index 000000000000..fd7cee8eb30b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/consul.md
@@ -0,0 +1 @@
+- `consul` has been updated to `1.16.0`. See the [release note](https://github.com/hashicorp/consul/releases/tag/v1.16.0) for more details. Once a new Consul version has started and upgraded its data directory, it generally cannot be downgraded to the previous version.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/dagger.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/dagger.md
new file mode 100644
index 000000000000..0e1c862a5420
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/dagger.md
@@ -0,0 +1 @@
+- `dagger` was removed because using a package called `dagger` and packaging it from source violates their trademark policy.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/emacs-macport.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/emacs-macport.md
new file mode 100644
index 000000000000..24532e4ec2e8
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/emacs-macport.md
@@ -0,0 +1 @@
+- Emacs macport version 29 was introduced.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/emacs29.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/emacs29.md
new file mode 100644
index 000000000000..3c7eb1836dc9
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/emacs29.md
@@ -0,0 +1 @@
+- Emacs mainline version 29 was introduced. This new version includes many major additions, most notably `tree-sitter` support (enabled by default) and the pgtk variant (useful for Wayland users), which is available under the attribute `emacs29-pgtk`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/etcd.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/etcd.md
new file mode 100644
index 000000000000..250677c376a9
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/etcd.md
@@ -0,0 +1 @@
+- `etcd` has been updated to 3.5, you will want to read the [3.3 to 3.4](https://etcd.io/docs/v3.5/upgrades/upgrade_3_4/) and [3.4 to 3.5](https://etcd.io/docs/v3.5/upgrades/upgrade_3_5/) upgrade guides
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/getent.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/getent.md
new file mode 100644
index 000000000000..773d5e36e2a9
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/getent.md
@@ -0,0 +1 @@
+- `getent` has been moved from `glibc`'s `bin` output to its own dedicated output, reducing closure size for many dependents. Dependents using the `getent` alias should not be affected; others should move from using `glibc.bin` or `getBin glibc` to `getent` (which also improves compatibility with non-glibc platforms).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/gitlab.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/gitlab.md
new file mode 100644
index 000000000000..dd25c6b98ee9
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/gitlab.md
@@ -0,0 +1 @@
+- `gitlab` installations created or updated between versions \[15.11.0, 15.11.2] have an incorrect database schema. This will become a problem when upgrading to `gitlab` >=16.2.0. A workaround for affected users can be found in the [GitLab docs](https://docs.gitlab.com/ee/update/versions/gitlab_16_changes.html#undefined-column-error-upgrading-to-162-or-later).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/go-ethereum.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/go-ethereum.md
new file mode 100644
index 000000000000..7f8bd8263950
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/go-ethereum.md
@@ -0,0 +1 @@
+- The `go-ethereum` package has been updated to v1.12.0. This drops support for proof-of-work. Its GraphQL API now encodes all numeric values as hex strings and the GraphQL UI is updated to version 2.0. The default database has changed from `leveldb` to `pebble` but `leveldb` can be forced with the --db.engine=leveldb flag. The `checkpoint-admin` command was [removed along with trusted checkpoints](https://github.com/ethereum/go-ethereum/pull/27147).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/graalcepackages_graalpy.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/graalcepackages_graalpy.md
new file mode 100644
index 000000000000..4396debcab90
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/graalcepackages_graalpy.md
@@ -0,0 +1 @@
+- GraalPy (`graalCEPackages.graalpy`), TruffleRuby (`graalCEPackages.truffleruby`), GraalJS (`graalCEPackages.graaljs`) and GraalNodeJS (`grallCEPackages.graalnodejs`) are now indepedent from the main GraalVM derivation.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/graalvm-ce.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/graalvm-ce.md
new file mode 100644
index 000000000000..72dbdc1a8999
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/graalvm-ce.md
@@ -0,0 +1 @@
+- GraalVM has been updated to the latest version, and this brings significant changes. Upstream don't release multiple versions targeting different JVMs anymore, so now we only have one GraalVM derivation (`graalvm-ce`). While at first glance the version may seem a downgrade (22.3.1 -> 21.0.0), the major version is now following the JVM it targets (so this latest version targets JVM 21). Also some products like `llvm-installable-svm` and `native-image-svm` were incorporate to the main GraalVM derivation, so they're included by default.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hail.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hail.md
new file mode 100644
index 000000000000..d1b44af97be3
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hail.md
@@ -0,0 +1 @@
+- The `hail` NixOS module was removed, as `hail` was unmaintained since 2017.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hashedpassword.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hashedpassword.md
new file mode 100644
index 000000000000..1a0d245b0225
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hashedpassword.md
@@ -0,0 +1 @@
+- The `users.users.<name>.passwordFile` has been renamed to `users.users.<name>.hashedPasswordFile` to avoid possible confusions. The option is in fact the file-based version of `hashedPassword`, not `password`, and expects a file containing the {manpage}`crypt(3)` hash of the user password.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/haskellpackages.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/haskellpackages.md
new file mode 100644
index 000000000000..d863d8689224
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/haskellpackages.md
@@ -0,0 +1 @@
+- The following packages in `haskellPackages` have now a separate bin output: `cabal-fmt`, `calligraphy`, `eventlog2html`, `ghc-debug-brick`, `hindent`, `nixfmt`, `releaser`. This means you need to replace e.g. `"${pkgs.haskellPackages.nixfmt}/bin/nixfmt"` with `"${lib.getBin pkgs.haskellPackages.nixfmt}/bin/nixfmt"` or `"${lib.getExe pkgs.haskellPackages.nixfmt}"`. The binaries also won’t be in scope if you rely on them being installed e.g. via `ghcWithPackages`. `environment.packages` picks the `bin` output automatically, so for normal installation no intervention is required. Also, toplevel attributes like `pkgs.nixfmt` are not impacted negatively by this change.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/himalaya.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/himalaya.md
new file mode 100644
index 000000000000..44d35547ecc7
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/himalaya.md
@@ -0,0 +1 @@
+- `himalaya` has been updated to `0.8.0`, which drops the native TLS support (in favor of Rustls) and add OAuth 2.0 support. See the [release note](https://github.com/soywod/himalaya/releases/tag/v0.8.0) for more details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hip.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hip.md
new file mode 100644
index 000000000000..3a4cb16607ad
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/hip.md
@@ -0,0 +1 @@
+- `hip`, `rocm-opencl-runtime`, `rocm-opencl-icd`, and `rocclr` have been combined into `rocmPackages.clr`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/html-proofer.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/html-proofer.md
new file mode 100644
index 000000000000..961460022f6c
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/html-proofer.md
@@ -0,0 +1 @@
+- The `html-proofer` package has been updated from major version 3 to major version 5, which includes [breaking changes](https://github.com/gjtorikian/html-proofer/blob/v5.0.8/UPGRADING.md).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/isc-dhcp.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/isc-dhcp.md
new file mode 100644
index 000000000000..125b687b426a
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/isc-dhcp.md
@@ -0,0 +1 @@
+- The ISC DHCP package and corresponding module have been removed, because they are end of life upstream. See https://www.isc.org/blogs/isc-dhcp-eol/ for details and switch to a different DHCP implementation like kea or dnsmasq.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/jack_.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/jack_.md
new file mode 100644
index 000000000000..fece809afa3b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/jack_.md
@@ -0,0 +1 @@
+- JACK tools (`jack_*` except `jack_control`) have moved from the `jack2` package to `jack-example-tools`
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/kops.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/kops.md
new file mode 100644
index 000000000000..2b51bd02b7df
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/kops.md
@@ -0,0 +1 @@
+- The default `kops` version is now 1.28.0 and support for 1.25 and older has been dropped.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/kratos.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/kratos.md
new file mode 100644
index 000000000000..0d5656dd167c
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/kratos.md
@@ -0,0 +1 @@
+- `kratos` has been updated from 0.10.1 to the first stable version 1.0.0, please read the [0.10.1 to 0.11.0](https://github.com/ory/kratos/releases/tag/v0.11.0), [0.11.0 to 0.11.1](https://github.com/ory/kratos/releases/tag/v0.11.1), [0.11.1 to 0.13.0](https://github.com/ory/kratos/releases/tag/v0.13.0) and [0.13.0 to 1.0.0](https://github.com/ory/kratos/releases/tag/v1.0.0) upgrade guides. The most notable breaking change is the introduction of one-time passwords (`code`) and update of the default recovery strategy from `link` to `code`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/lib_attrsets_foldlattrs.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/lib_attrsets_foldlattrs.md
new file mode 100644
index 000000000000..c29184db9c53
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/lib_attrsets_foldlattrs.md
@@ -0,0 +1 @@
+- [`lib.attrsets.foldlAttrs`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.attrsets.foldlAttrs) now always evaluates the initial accumulator argument first.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/lib_lists_foldl'.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/lib_lists_foldl'.md
new file mode 100644
index 000000000000..c03533aa8d6a
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/lib_lists_foldl'.md
@@ -0,0 +1,2 @@
+- [`lib.lists.foldl'`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.lists.foldl-prime) now always evaluates the initial accumulator argument first.
+  If you depend on the lazier behavior, consider using [`lib.lists.foldl`](https://nixos.org/manual/nixpkgs/stable#function-library-lib.lists.foldl) or [`builtins.foldl'`](https://nixos.org/manual/nix/stable/language/builtins.html#builtins-foldl') instead.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/llvmpackages_rocm.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/llvmpackages_rocm.md
new file mode 100644
index 000000000000..dc92d54bc401
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/llvmpackages_rocm.md
@@ -0,0 +1 @@
+- `llvmPackages_rocm` has been moved to `rocmPackages.llvm`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/mariadb.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/mariadb.md
new file mode 100644
index 000000000000..6efd782e4cea
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/mariadb.md
@@ -0,0 +1 @@
+- `mariadb` now defaults to `mariadb_1011` instead of `mariadb_106`, meaning the default version was upgraded from 10.6.x to 10.11.x. See the [upgrade notes](https://mariadb.com/kb/en/upgrading-from-mariadb-10-6-to-mariadb-10-11/) for potential issues.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/matrix-synapse.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/matrix-synapse.md
new file mode 100644
index 000000000000..7cf45e415421
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/matrix-synapse.md
@@ -0,0 +1,6 @@
+- The `matrix-synapse` package & module have undergone some significant internal changes, for most setups no intervention is needed, though:
+  - The option [`services.matrix-synapse.package`](#opt-services.matrix-synapse.package) is now read-only. For modifying the package, use an overlay which modifies `matrix-synapse-unwrapped` instead. More on that below.
+  - The `enableSystemd` & `enableRedis` arguments have been removed and `matrix-synapse` has been renamed to `matrix-synapse-unwrapped`. Also, several optional dependencies (such as `psycopg2` or `authlib`) have been removed.
+  - These optional dependencies are automatically added via a wrapper (`pkgs.matrix-synapse.override { extras = ["redis"]; }` for `hiredis` & `txredisapi` for instance) if the relevant config section is declared in `services.matrix-synapse.settings`. For instance, if `services.matrix-synapse.settings.redis.enabled` is set to `true`, `"redis"` will be automatically added to the `extras` list of `pkgs.matrix-synapse`.
+  - A list of all extras (and the extras enabled by default) can be found at the [option's reference for `services.matrix-synapse.extras`](#opt-services.matrix-synapse.extras).
+  - In some cases (e.g. for running synapse workers) it was necessary to re-use the `PYTHONPATH` of `matrix-synapse.service`'s environment to have all plugins available. This isn't necessary anymore, instead `config.services.matrix-synapse.package` can be used as it points to the wrapper with properly configured `extras` and also all plugins defined via [`services.matrix-synapse.plugins`](#opt-services.matrix-synapse.plugins) available. This is also the reason for why the option is read-only now, it's supposed to be set by the module only.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/mu.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/mu.md
new file mode 100644
index 000000000000..861e84550ca7
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/mu.md
@@ -0,0 +1 @@
+- `mu` now does not install `mu4e` files by default.  Users should get `mu4e` from Emacs lisp package set `emacs.pkgs.mu4e`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nano.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nano.md
new file mode 100644
index 000000000000..8a4f63256b00
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nano.md
@@ -0,0 +1 @@
+- `nano` was removed from `environment.defaultPackages`. To not leave systems without a editor, now `programs.nano.enable` is enabled by default.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/netbox.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/netbox.md
new file mode 100644
index 000000000000..06bab4ce7b4e
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/netbox.md
@@ -0,0 +1 @@
+- `netbox` was updated to 3.6. NixOS' `services.netbox.package` still defaults to 3.5 if `stateVersion` is earlier than 23.11. Please review upstream's breaking changes [for 3.6.0](https://github.com/netbox-community/netbox/releases/tag/v3.6.0) and upgrade NetBox by changing `services.netbox.package`. Database migrations will be run automatically.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/network-online_target.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/network-online_target.md
new file mode 100644
index 000000000000..0a03667af10e
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/network-online_target.md
@@ -0,0 +1,2 @@
+- `network-online.target` has been fixed to no longer time out for systems with `networking.useDHCP = true` and `networking.useNetworkd = true`.
+  Workarounds for this can be removed.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/networking_networkmanager_firewallbackend.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/networking_networkmanager_firewallbackend.md
new file mode 100644
index 000000000000..1760263905d5
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/networking_networkmanager_firewallbackend.md
@@ -0,0 +1 @@
+- `networking.networkmanager.firewallBackend` was removed as NixOS is now using iptables-nftables-compat even when using iptables, therefore Networkmanager now uses the nftables backend unconditionally.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nix-prefetch-git.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nix-prefetch-git.md
new file mode 100644
index 000000000000..0616e322232c
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nix-prefetch-git.md
@@ -0,0 +1 @@
+- `nix-prefetch-git` now ignores global and user git config, to improve reproducibility.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nixpkgs_config.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nixpkgs_config.md
new file mode 100644
index 000000000000..f06b4c6cd9e3
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/nixpkgs_config.md
@@ -0,0 +1 @@
+- Setting `nixpkgs.config` options while providing an external `pkgs` instance will now raise an error instead of silently ignoring the options. NixOS modules no longer set `nixpkgs.config` to accomodate this. This specifically affects `services.locate`, `services.xserver.displayManager.lightdm.greeters.tiny` and `programs.firefox` NixOS modules. No manual intervention should be required in most cases, however, configurations relying on those modules affecting packages outside the system environment should switch to explicit overlays.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/noto-fonts-emoji.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/noto-fonts-emoji.md
new file mode 100644
index 000000000000..8274a146c64f
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/noto-fonts-emoji.md
@@ -0,0 +1,2 @@
+- Package `noto-fonts-emoji` was renamed to `noto-fonts-color-emoji`;
+  see [#221181](https://github.com/NixOS/nixpkgs/issues/221181).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/null.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/null.md
new file mode 100644
index 000000000000..0721b22a8511
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/null.md
@@ -0,0 +1 @@
+- The [services.caddy.acmeCA](#opt-services.caddy.acmeCA) option now defaults to `null` instead of `"https://acme-v02.api.letsencrypt.org/directory"`, to use all of Caddy's default ACME CAs and enable Caddy's automatic issuer fallback feature by default, as recommended by upstream.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/odoo.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/odoo.md
new file mode 100644
index 000000000000..8a2556157e06
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/odoo.md
@@ -0,0 +1 @@
+- `odoo` now defaults to 16, updated from 15.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pash.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pash.md
new file mode 100644
index 000000000000..ddfaeeed208a
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pash.md
@@ -0,0 +1 @@
+- Package `pash` was removed due to being archived upstream. Use `powershell` as an alternative.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pass.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pass.md
new file mode 100644
index 000000000000..4d83cf049432
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pass.md
@@ -0,0 +1 @@
+- `pass` now does not contain `password-store.el`.  Users should get `password-store.el` from Emacs lisp package set `emacs.pkgs.password-store`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pharo.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pharo.md
new file mode 100644
index 000000000000..64ead90368e7
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pharo.md
@@ -0,0 +1 @@
+- `pharo` has been updated to latest stable (PharoVM 10.0.5), which is compatible with the latest stable and oldstable images (Pharo 10 and 11). The VM in question is the 64bit Spur. The 32bit version has been dropped due to lack of maintenance. The Cog VM has been deleted because it is severily outdated. Finally, the `pharo-launcher` package has been deleted because it was not compatible with the newer VM, and due to lack of maintenance.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/php-default.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/php-default.md
new file mode 100644
index 000000000000..d732180213f0
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/php-default.md
@@ -0,0 +1 @@
+- PHP now defaults to PHP 8.2, updated from 8.1.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/php80.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/php80.md
new file mode 100644
index 000000000000..d88162a8f11b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/php80.md
@@ -0,0 +1 @@
+- `php80` is no longer supported due to upstream not supporting this version anymore.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pict-rs.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pict-rs.md
new file mode 100644
index 000000000000..bacffe5104c8
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/pict-rs.md
@@ -0,0 +1 @@
+- `pict-rs` was upgraded from 0.3 to 0.4 and contains an incompatible database & configuration change. To upgrade on systems with `stateVersion = "23.05";` or older follow the migration steps from https://git.asonix.dog/asonix/pict-rs#user-content-0-3-to-0-4-migration-guide and set `services.pict-rs.package = pkgs.pict-rs;`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/programs_nano_nanorc.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/programs_nano_nanorc.md
new file mode 100644
index 000000000000..b9ba274651cb
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/programs_nano_nanorc.md
@@ -0,0 +1 @@
+- `programs.nano.nanorc` and `programs.nano.syntaxHighlight` no longer have an effect unless `programs.nano.enable` is set to true which is the default.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/prometheus-unbound-exporter.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/prometheus-unbound-exporter.md
new file mode 100644
index 000000000000..6c5a95354b3f
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/prometheus-unbound-exporter.md
@@ -0,0 +1,2 @@
+- `prometheus-unbound-exporter` has been replaced by the Let's Encrypt maintained version, since the previous version was archived. This requires some changes to the module configuration, most notable `controlInterface` needs migration
+   towards `unbound.host` and requires either the `tcp://` or `unix://` URI scheme.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/python3_pkgs_fetchpypi.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/python3_pkgs_fetchpypi.md
new file mode 100644
index 000000000000..9f9eafc6ee75
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/python3_pkgs_fetchpypi.md
@@ -0,0 +1 @@
+- `python3.pkgs.fetchPypi` (and `python3Packages.fetchPypi`) has been deprecated in favor of top-level `fetchPypi`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/python3_pkgs_sequoia.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/python3_pkgs_sequoia.md
new file mode 100644
index 000000000000..ffba8b6975c9
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/python3_pkgs_sequoia.md
@@ -0,0 +1 @@
+- `python3.pkgs.sequoia` was removed in favor of `python3.pkgs.pysequoia`. The latter package is based on upstream's dedicated repository for sequoia's Python bindings, where the Python bindings from [gitlab:sequoia-pgp/sequoia](https://gitlab.com/sequoia-pgp/sequoia) were removed long ago.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/rome.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/rome.md
new file mode 100644
index 000000000000..51c7437e0a2b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/rome.md
@@ -0,0 +1 @@
+- `rome` was removed because it is no longer maintained and is succeeded by `biome`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/security_sudo_extrarules.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/security_sudo_extrarules.md
new file mode 100644
index 000000000000..da05997b37c5
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/security_sudo_extrarules.md
@@ -0,0 +1,4 @@
+- `security.sudo.extraRules` now includes `root`'s default rule, with ordering
+  priority 400. This is functionally identical for users not specifying rule
+  order, or relying on `mkBefore` and `mkAfter`, but may impact users calling
+  `mkOrder n` with n ≤ 400.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/service_borgmatic_settings_location.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/service_borgmatic_settings_location.md
new file mode 100644
index 000000000000..6876cfd8a07d
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/service_borgmatic_settings_location.md
@@ -0,0 +1 @@
+- `service.borgmatic.settings.location` and `services.borgmatic.configurations.<name>.location` are deprecated, please move your options out of sections to the global scope.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_ananicy_extrarules.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_ananicy_extrarules.md
new file mode 100644
index 000000000000..455a9dbf9f49
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_ananicy_extrarules.md
@@ -0,0 +1 @@
+- The `services.ananicy.extraRules` option now has the type of `listOf attrs` instead of `string`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_caddy_enablereload.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_caddy_enablereload.md
new file mode 100644
index 000000000000..925641129cd5
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_caddy_enablereload.md
@@ -0,0 +1 @@
+- The Caddy module gained a new option named `services.caddy.enableReload` which is enabled by default. It allows reloading the service instead of restarting it, if only a config file has changed. This option must be disabled if you have turned off the [Caddy admin API](https://caddyserver.com/docs/caddyfile/options#admin). If you keep this option enabled, you should consider setting [`grace_period`](https://caddyserver.com/docs/caddyfile/options#grace-period) to a non-infinite value to prevent Caddy from delaying the reload indefinitely.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_ddclient.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_ddclient.md
new file mode 100644
index 000000000000..7c39ce45cd6a
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_ddclient.md
@@ -0,0 +1 @@
+- `services.ddclient` has been removed on the request of the upstream maintainer because it is unmaintained and has bugs. Please switch to a different software like `inadyn` or `knsupdate`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_hostapd.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_hostapd.md
new file mode 100644
index 000000000000..4771f17c2686
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_hostapd.md
@@ -0,0 +1,5 @@
+- The `services.hostapd` module was rewritten to support `passwordFile` like options, WPA3-SAE, and management of multiple interfaces. This breaks compatibility with older configurations.
+  - `hostapd` is now started with additional systemd sandbox/hardening options for better security.
+  - `services.hostapd.interface` was replaced with a per-radio and per-bss configuration scheme using [services.hostapd.radios](#opt-services.hostapd.radios).
+  - `services.hostapd.wpa` has been replaced by [services.hostapd.radios.&lt;name&gt;.networks.&lt;name&gt;.authentication.wpaPassword](#opt-services.hostapd.radios._name_.networks._name_.authentication.wpaPassword) and [services.hostapd.radios.&lt;name&gt;.networks.&lt;name&gt;.authentication.saePasswords](#opt-services.hostapd.radios._name_.networks._name_.authentication.saePasswords) which configure WPA2-PSK and WP3-SAE respectively.
+  - The default authentication has been changed to WPA3-SAE. Options for other (legacy) schemes are still available.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_keyd.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_keyd.md
new file mode 100644
index 000000000000..5fd27204e46c
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_keyd.md
@@ -0,0 +1 @@
+- `services.keyd` changed API. Now you can create multiple configuration files.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_knot.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_knot.md
new file mode 100644
index 000000000000..032514fb3c9a
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_knot.md
@@ -0,0 +1 @@
+- `services.knot` now supports `.settings` from RFC42.  The previous `.extraConfig` still works the same, but it displays a warning now.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_lemmy_settings_federation.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_lemmy_settings_federation.md
new file mode 100644
index 000000000000..71ae8569b804
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_lemmy_settings_federation.md
@@ -0,0 +1 @@
+- `services.lemmy.settings.federation` was removed in 0.17.0 and no longer has any effect. To enable federation, the hostname must be set in the configuration file and then federation must be enabled in the admin web UI. See the [release notes](https://github.com/LemmyNet/lemmy/blob/c32585b03429f0f76d1e4ff738786321a0a9df98/RELEASES.md#upgrade-instructions) for more details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_mtr-exporter_target.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_mtr-exporter_target.md
new file mode 100644
index 000000000000..0a6730c7b62c
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_mtr-exporter_target.md
@@ -0,0 +1 @@
+- The `services.mtr-exporter.target` has been removed in favor of `services.mtr-exporter.jobs` which allows specifying multiple targets.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_networking_networkmanager_enablefccunlock.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_networking_networkmanager_enablefccunlock.md
new file mode 100644
index 000000000000..87f0288d13e3
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_networking_networkmanager_enablefccunlock.md
@@ -0,0 +1 @@
+- The option `services.networking.networkmanager.enableFccUnlock` was removed in favor of `networking.networkmanager.fccUnlockScripts`, which allows specifying unlock scripts explicitly. The previous option simply did enable all unlock scripts bundled with ModemManager, which is risky, and didn't allow using vendor-provided unlock scripts at all.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_nextcloud_phpoptions.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_nextcloud_phpoptions.md
new file mode 100644
index 000000000000..dff72dc1691b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_nextcloud_phpoptions.md
@@ -0,0 +1,15 @@
+- The default priorities of [`services.nextcloud.phpOptions`](#opt-services.nextcloud.phpOptions) have changed. This means that e.g.
+  `services.nextcloud.phpOptions."opcache.interned_strings_buffer" = "23";` doesn't discard all of the other defaults from this option
+  anymore. The attribute values of `phpOptions` are still defaults, these can be overridden as shown here.
+
+  To override all of the options (including including `upload_max_filesize`, `post_max_size`
+  and `memory_limit` which all point to [`services.nextcloud.maxUploadSize`](#opt-services.nextcloud.maxUploadSize)
+  by default) can be done like this:
+
+  ```nix
+  {
+    services.nextcloud.phpOptions = lib.mkForce {
+      /* ... */
+    };
+  }
+  ```
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_outline_sequelizearguments.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_outline_sequelizearguments.md
new file mode 100644
index 000000000000..467e237373d0
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_outline_sequelizearguments.md
@@ -0,0 +1 @@
+- `services.outline.sequelizeArguments` has been removed, as `outline` no longer executes database migrations via the `sequelize` cli.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_vaultwarden_config.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_vaultwarden_config.md
new file mode 100644
index 000000000000..b46cde2da3ba
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_vaultwarden_config.md
@@ -0,0 +1 @@
+- The `services.vaultwarden.config` option default value was changed to make Vaultwarden only listen on localhost, following the [secure defaults for most NixOS services](https://github.com/NixOS/nixpkgs/issues/100192).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_xserver_xkb.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_xserver_xkb.md
new file mode 100644
index 000000000000..57a7b6303520
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/services_xserver_xkb.md
@@ -0,0 +1 @@
+- X keyboard extension (XKB) options have been reorganized into a single attribute set, `services.xserver.xkb`. Specifically, `services.xserver.layout` is now `services.xserver.xkb.layout`, `services.xserver.xkbModel` is now `services.xserver.xkb.model`, `services.xserver.xkbOptions` is now `services.xserver.xkb.options`, `services.xserver.xkbVariant` is now `services.xserver.xkb.variant`, and `services.xserver.xkbDir` is now `services.xserver.xkb.dir`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/spamassassin.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/spamassassin.md
new file mode 100644
index 000000000000..ad41e92de6e0
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/spamassassin.md
@@ -0,0 +1 @@
+- `spamassassin` no longer supports the `Hashcash` module. The module needs to be removed from the `loadplugin` list if it was copied over from the default `initPreConf` option.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/stateversion.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/stateversion.md
new file mode 100644
index 000000000000..0842e7d41a31
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/stateversion.md
@@ -0,0 +1 @@
+- mdraid support is now optional. This reduces initramfs size and prevents the potentially undesired automatic detection and activation of software RAID pools. It is disabled by default in new configurations (determined by `stateVersion`), but the appropriate settings will be generated by `nixos-generate-config` when installing to a software RAID device, so the standard installation procedure should be unaffected. If you have custom configs relying on mdraid, ensure that you use `stateVersion` correctly or set `boot.swraid.enable` manually. On systems with an updated `stateVersion` we now also emit warnings if `mdadm.conf` does not contain the minimum required configuration necessary to run the dynamically enabled monitoring daemons.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-growfs.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-growfs.md
new file mode 100644
index 000000000000..5595a3a43a6e
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-growfs.md
@@ -0,0 +1 @@
+- `fileSystems.<name>.autoResize` now uses `systemd-growfs` to resize the file system online in stage 2. This means that `f2fs` and `ext2` can no longer be auto resized, while `xfs` and `btrfs` now can be.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-makefs.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-makefs.md
new file mode 100644
index 000000000000..7949d6b60a72
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-makefs.md
@@ -0,0 +1 @@
+- `fileSystems.<name>.autoFormat` now uses `systemd-makefs`, which does not accept formatting options. Therefore, `fileSystems.<name>.formatOptions` has been removed.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-run.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-run.md
new file mode 100644
index 000000000000..e4decb68dbe5
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/systemd-run.md
@@ -0,0 +1 @@
+- `nixos-rebuild {switch,boot,test,dry-activate}` now runs the system activation inside `systemd-run`, creating an ephemeral systemd service and protecting the system switch against issues like network disconnections during remote (e.g. SSH) sessions. This has the side effect of running the switch in an isolated environment, that could possible break post-switch scripts that depends on things like environment variables being set. If you want to opt-out from this behavior for now, you may set the `NIXOS_SWITCH_USE_DIRTY_ENV` environment variable before running `nixos-rebuild`. However, keep in mind that this option will be removed in the future.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/util-linux.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/util-linux.md
new file mode 100644
index 000000000000..686bc628c072
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/util-linux.md
@@ -0,0 +1 @@
+- `util-linux` is now supported on Darwin and is no longer an alias to `unixtools`. Use the `unixtools.util-linux` package for access to the Apple variants of the utilities.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/varnish.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/varnish.md
new file mode 100644
index 000000000000..fee453c05731
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/varnish.md
@@ -0,0 +1 @@
+- `varnish` was upgraded from 7.2.x to 7.4.x, see https://varnish-cache.org/docs/7.3/whats-new/upgrading-7.3.html and https://varnish-cache.org/docs/7.4/whats-new/upgrading-7.4.html for upgrade notes. The current LTS version is still offered as `varnish60`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/vlock.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/vlock.md
new file mode 100644
index 000000000000..c02a49de75c1
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/vlock.md
@@ -0,0 +1 @@
+- The `vlock` program from the `kbd` package has been moved into its own package output and should now be referenced explicitly as `kbd.vlock` or replaced with an alternative such as the standalone `vlock` package or `physlock`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/woodpecker-.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/woodpecker-.md
new file mode 100644
index 000000000000..8104fffb7c78
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/woodpecker-.md
@@ -0,0 +1 @@
+- The `woodpecker-*` CI packages have been updated to 1.0.0. This release is wildly incompatible with the 0.15.X versions that were previously packaged. Please read [upstream's documentation](https://woodpecker-ci.org/docs/next/migrations#100) to learn how to update your CI configurations.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/writetextfile.md b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/writetextfile.md
new file mode 100644
index 000000000000..873715af2a6b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/incompatibilities/writetextfile.md
@@ -0,0 +1 @@
+- `writeTextFile` now requires `executable` to be boolean, values like `null` or `""` will now fail to evaluate.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/acme-dns.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/acme-dns.md
new file mode 100644
index 000000000000..ac9b16a6f69f
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/acme-dns.md
@@ -0,0 +1 @@
+- [acme-dns](https://github.com/joohoi/acme-dns), a limited DNS server to handle ACME DNS challenges easily and securely. Available as [services.acme-dns](#opt-services.acme-dns.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/anuko-time-tracker.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/anuko-time-tracker.md
new file mode 100644
index 000000000000..9f26f90b5c35
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/anuko-time-tracker.md
@@ -0,0 +1 @@
+- [Anuko Time Tracker](https://github.com/anuko/timetracker), a simple, easy to use, open source time tracking system. Available as [services.anuko-time-tracker](#opt-services.anuko-time-tracker.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/apache-guacamole.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/apache-guacamole.md
new file mode 100644
index 000000000000..d767c00d3dec
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/apache-guacamole.md
@@ -0,0 +1 @@
+- [Apache Guacamole](https://guacamole.apache.org/), a cross-platform, clientless remote desktop gateway. Available as [services.guacamole-server](#opt-services.guacamole-server.enable) and [services.guacamole-client](#opt-services.guacamole-client.enable) services.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/audiobookshelf.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/audiobookshelf.md
new file mode 100644
index 000000000000..62955d1c305e
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/audiobookshelf.md
@@ -0,0 +1 @@
+- [audiobookshelf](https://github.com/advplyr/audiobookshelf/), a self-hosted audiobook and podcast server. Available as [services.audiobookshelf](#opt-services.audiobookshelf.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/avoid-merge-conflict.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/avoid-merge-conflict.md
new file mode 100644
index 000000000000..f83002c4b248
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/avoid-merge-conflict.md
@@ -0,0 +1 @@
+<!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/castopod.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/castopod.md
new file mode 100644
index 000000000000..b08ec4ffbd19
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/castopod.md
@@ -0,0 +1 @@
+- [Castopod](https://castopod.org/), an open-source hosting platform made for podcasters who want to engage and interact with their audience. Available as [services.castopod](#opt-services.castopod.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/ebusd.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/ebusd.md
new file mode 100644
index 000000000000..1620776b2f9a
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/ebusd.md
@@ -0,0 +1 @@
+- [ebusd](https://ebusd.eu), a daemon for handling communication with eBUS devices connected to a 2-wire bus system (“energy bus” used by numerous heating systems). Available as [services.ebusd](#opt-services.ebusd.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/eris-server.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/eris-server.md
new file mode 100644
index 000000000000..1b2cc0ecd2a9
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/eris-server.md
@@ -0,0 +1 @@
+- [eris-server](https://codeberg.org/eris/eris-go). [ERIS](https://eris.codeberg.page/) is an encoding for immutable storage and this server provides block exchange as well as content decoding over HTTP and through a FUSE file-system. Available as [services.eris-server](#opt-services.eris-server.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/ferretdb.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/ferretdb.md
new file mode 100644
index 000000000000..fec856faa731
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/ferretdb.md
@@ -0,0 +1 @@
+- [ferretdb](https://www.ferretdb.io/), an open-source proxy, converting the MongoDB 6.0+ wire protocol queries to PostgreSQL or SQLite. Available as [services.ferretdb](options.html#opt-services.ferretdb.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/frp.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/frp.md
new file mode 100644
index 000000000000..766fe78f1b52
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/frp.md
@@ -0,0 +1 @@
+- [frp](https://github.com/fatedier/frp), a fast reverse proxy to help you expose a local server behind a NAT or firewall to the Internet. Available as [services.frp](#opt-services.frp.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/gotosocial.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/gotosocial.md
new file mode 100644
index 000000000000..ce4407a0f345
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/gotosocial.md
@@ -0,0 +1 @@
+- [GoToSocial](https://gotosocial.org/), an ActivityPub social network server, written in Golang. Available as [services.gotosocial](#opt-services.gotosocial.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/hddfancontrol.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/hddfancontrol.md
new file mode 100644
index 000000000000..b94c9f6aac16
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/hddfancontrol.md
@@ -0,0 +1 @@
+- [hddfancontrol](https://github.com/desbma/hddfancontrol), a service to regulate fan speeds based on hard drive temperature. Available as [services.hddfancontrol](#opt-services.hddfancontrol.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/honk.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/honk.md
new file mode 100644
index 000000000000..10cce09724a6
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/honk.md
@@ -0,0 +1,2 @@
+- [Honk](https://humungus.tedunangst.com/r/honk), a complete ActivityPub server with minimal setup and support costs.
+  Available as [services.honk](#opt-services.honk.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/infiniband.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/infiniband.md
new file mode 100644
index 000000000000..2266d631e28a
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/infiniband.md
@@ -0,0 +1 @@
+- hardware/infiniband.nix adds infiniband subnet manager support using an [opensm](https://github.com/linux-rdma/opensm) systemd-template service, instantiated on card guids. The module also adds kernel modules and cli tooling to help administrators debug and measure performance. Available as [hardware.infiniband.enable](#opt-hardware.infiniband.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/jool.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/jool.md
new file mode 100644
index 000000000000..deb82b017215
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/jool.md
@@ -0,0 +1 @@
+- [Jool](https://nicmx.github.io/Jool/en/index.html), a kernelspace NAT64 and SIIT implementation, providing translation between IPv4 and IPv6. Available as [networking.jool.enable](#opt-networking.jool.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/librenms.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/librenms.md
new file mode 100644
index 000000000000..e6bbff3b3781
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/librenms.md
@@ -0,0 +1 @@
+- [LibreNMS](https://www.librenms.org), a auto-discovering PHP/MySQL/SNMP based network monitoring. Available as [services.librenms](#opt-services.librenms.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/mautrix-whatsapp.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/mautrix-whatsapp.md
new file mode 100644
index 000000000000..c5e01eac660f
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/mautrix-whatsapp.md
@@ -0,0 +1 @@
+- [mautrix-whatsapp](https://docs.mau.fi/bridges/go/whatsapp/index.html) A Matrix-WhatsApp puppeting bridge
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/mchprs.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/mchprs.md
new file mode 100644
index 000000000000..339788d7325b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/mchprs.md
@@ -0,0 +1 @@
+- [MCHPRS](https://github.com/MCHPR/MCHPRS), a multithreaded Minecraft server built for redstone. Available as [services.mchprs](#opt-services.mchprs.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/mobilizon.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/mobilizon.md
new file mode 100644
index 000000000000..c78f37c340c3
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/mobilizon.md
@@ -0,0 +1 @@
+- [Mobilizon](https://joinmobilizon.org/), a Fediverse platform for publishing events.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/netclient.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/netclient.md
new file mode 100644
index 000000000000..4d0a0f1d438b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/netclient.md
@@ -0,0 +1 @@
+- [netclient](https://github.com/gravitl/netclient), an automated WireGuard® Management Client. Available as [services.netclient](#opt-services.netclient.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/nncp.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/nncp.md
new file mode 100644
index 000000000000..8930799872ee
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/nncp.md
@@ -0,0 +1 @@
+- [NNCP](http://www.nncpgo.org/). Added nncp-daemon and nncp-caller services. Configuration is set with [programs.nncp.settings](#opt-programs.nncp.settings) and the daemons are enabled at [services.nncp](#opt-services.nncp.caller.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/ns-usbloader.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/ns-usbloader.md
new file mode 100644
index 000000000000..a9b41866e2e2
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/ns-usbloader.md
@@ -0,0 +1 @@
+* [NS-USBLoader](https://github.com/developersu/ns-usbloader/), an all-in-one tool for managing Nintendo Switch homebrew. Available as [programs.ns-usbloader](#opt-programs.ns-usbloader.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/osquery.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/osquery.md
new file mode 100644
index 000000000000..bf2e8bf3134b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/osquery.md
@@ -0,0 +1 @@
+- [osquery](https://www.osquery.io/), a SQL powered operating system instrumentation, monitoring, and analytics.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/pgbouncer.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/pgbouncer.md
new file mode 100644
index 000000000000..1a9b63e4096a
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/pgbouncer.md
@@ -0,0 +1 @@
+- [pgBouncer](https://www.pgbouncer.org), a PostgreSQL connection pooler. Available as [services.pgbouncer](#opt-services.pgbouncer.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/prometheus-mysql-exporter.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/prometheus-mysql-exporter.md
new file mode 100644
index 000000000000..db8ced341438
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/prometheus-mysql-exporter.md
@@ -0,0 +1 @@
+- [Prometheus MySQL exporter](https://github.com/prometheus/mysqld_exporter), a MySQL server exporter for Prometheus. Available as [services.prometheus.exporters.mysqld](#opt-services.prometheus.exporters.mysqld.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/river.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/river.md
new file mode 100644
index 000000000000..b49e16d30a75
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/river.md
@@ -0,0 +1 @@
+- [river](https://github.com/riverwm/river), A dynamic tiling wayland compositor. Available as [programs.river](#opt-programs.river.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/sitespeed-io.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/sitespeed-io.md
new file mode 100644
index 000000000000..48a73fd1d190
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/sitespeed-io.md
@@ -0,0 +1 @@
+- [sitespeed-io](https://sitespeed.io), a tool that can generate metrics (timings, diagnostics) for websites. Available as [services.sitespeed-io](#opt-services.sitespeed-io.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/stalwart-mail.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/stalwart-mail.md
new file mode 100644
index 000000000000..0fde0ddd83d0
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/stalwart-mail.md
@@ -0,0 +1 @@
+- [stalwart-mail](https://stalw.art), an all-in-one email server (SMTP, IMAP, JMAP). Available as [services.stalwart-mail](#opt-services.stalwart-mail.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/systemd-sysupdate.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/systemd-sysupdate.md
new file mode 100644
index 000000000000..c5c8816ba22c
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/systemd-sysupdate.md
@@ -0,0 +1 @@
+- [systemd-sysupdate](https://www.freedesktop.org/software/systemd/man/systemd-sysupdate.html), atomically updates the host OS, container images, portable service images or other sources. Available as [systemd.sysupdate](opt-systemd.sysupdate).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/trunk-ng.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/trunk-ng.md
new file mode 100644
index 000000000000..20c21a8f674a
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/trunk-ng.md
@@ -0,0 +1 @@
+- [trunk-ng](https://github.com/ctron/trunk), A fork of `trunk`: Build, bundle & ship your Rust WASM application to the web
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/trust-dns.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/trust-dns.md
new file mode 100644
index 000000000000..884b1cd99071
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/trust-dns.md
@@ -0,0 +1 @@
+- [trust-dns](https://trust-dns.org/), a Rust based DNS server built to be safe and secure from the ground up. Available as [services.trust-dns](#opt-services.trust-dns.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/tuxedo-rs.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/tuxedo-rs.md
new file mode 100644
index 000000000000..5e77406f1410
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/tuxedo-rs.md
@@ -0,0 +1 @@
+- [tuxedo-rs](https://github.com/AaronErhardt/tuxedo-rs), Rust utilities for interacting with hardware from TUXEDO Computers.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/typesense.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/typesense.md
new file mode 100644
index 000000000000..e75cb44de3e3
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/typesense.md
@@ -0,0 +1 @@
+- [Typesense](https://github.com/typesense/typesense), a fast, typo-tolerant search engine for building delightful search experiences. Available as [services.typesense](#opt-services.typesense.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/wayfire.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/wayfire.md
new file mode 100644
index 000000000000..db6b119fe0ad
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/wayfire.md
@@ -0,0 +1 @@
+- [wayfire](https://wayfire.org), A modular and extensible wayland compositor. Available as [programs.wayfire](#opt-programs.wayfire.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/new-services/zitadel.md b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/zitadel.md
new file mode 100644
index 000000000000..08e841b2b267
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/new-services/zitadel.md
@@ -0,0 +1 @@
+- [ZITADEL](https://zitadel.com), a turnkey identity and access management platform. Available as [services.zitadel](#opt-services.zitadel.enable).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/django.md b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/django.md
new file mode 100644
index 000000000000..aa8ed682caf4
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/django.md
@@ -0,0 +1,11 @@
+- The `django` alias in the python package set was upgraded to Django 4.x.
+  Applications that consume Django should always pin their python environment
+  to a compatible major version, so they can move at their own pace.
+
+  ```nix
+  python = python3.override {
+    packageOverrides = self: super: {
+      django = super.django_3;
+    };
+  };
+  ```
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/electron.md b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/electron.md
new file mode 100644
index 000000000000..5a6018bbfeb6
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/electron.md
@@ -0,0 +1 @@
+- The `electron` packages now places its application files in `$out/libexec/electron` instead of `$out/lib/electron`. Packages using electron-builder will fail to build and need to be adjusted by changing `lib` to `libexec`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/extend.md b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/extend.md
new file mode 100644
index 000000000000..44f31dfd8807
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/extend.md
@@ -0,0 +1 @@
+- The `extend` function of `llvmPackages` has been removed due it coming from the `tools` attrset thus only extending the `tool` attrset. A possible replacement is to construct the set from `libraries` and `tools`, or patch nixpkgs.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/python3_pkgs_flitbuildhook.md b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/python3_pkgs_flitbuildhook.md
new file mode 100644
index 000000000000..27e09632df27
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/python3_pkgs_flitbuildhook.md
@@ -0,0 +1 @@
+- `python3.pkgs.flitBuildHook` has been removed. Use `flit-core` and `format = "pyproject"` instead.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/qemu-vm_nix1.md b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/qemu-vm_nix1.md
new file mode 100644
index 000000000000..1d24ab7b3eb8
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/qemu-vm_nix1.md
@@ -0,0 +1,11 @@
+- The `qemu-vm.nix` module by default now identifies block devices via
+  persistent names available in `/dev/disk/by-*`. Because the rootDevice is
+  identified by its filesystem label, it needs to be formatted before the VM is
+  started. The functionality of automatically formatting the rootDevice in the
+  initrd is removed from the QEMU module. However, for tests that depend on
+  this functionality, a test utility for the scripted initrd is added
+  (`nixos/tests/common/auto-format-root-device.nix`). To use this in a NixOS
+  test, import the module, e.g. `imports = [
+  ./common/auto-format-root-device.nix ];` When you use the systemd initrd, you
+  can automatically format the root device by setting
+  `virtualisation.fileSystems."/".autoFormat = true;`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/qemu-vm_nix2.md b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/qemu-vm_nix2.md
new file mode 100644
index 000000000000..b7fd9ed45823
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/qemu-vm_nix2.md
@@ -0,0 +1,5 @@
+- The `qemu-vm.nix` module now supports disabling overriding `fileSystems` with
+  `virtualisation.fileSystems`. This enables the user to boot VMs from
+  "external" disk images not created by the qemu-vm module. You can stop the
+  qemu-vm module from overriding `fileSystems` by setting
+  `virtualisation.fileSystems = lib.mkForce { };`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/teleport.md b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/teleport.md
new file mode 100644
index 000000000000..eb592ea09982
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/teleport.md
@@ -0,0 +1 @@
+- `teleport` has been upgraded from major version 12 to major version 14. Please see upstream [upgrade instructions](https://goteleport.com/docs/management/operations/upgrading/) and release notes for versions [13](https://goteleport.com/docs/changelog/#1300-050823) and [14](https://goteleport.com/docs/changelog/#1400-092023). Note that Teleport does not officially support upgrades across more than one major version at a time. If you're running Teleport server components, it is recommended to first upgrade to an intermediate 13.x version by setting `services.teleport.package = pkgs.teleport_13`. Afterwards, this option can be removed to upgrade to the default version (14).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/unpackphase.md b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/unpackphase.md
new file mode 100644
index 000000000000..d417bc08790f
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/nixpkgs-internals/unpackphase.md
@@ -0,0 +1 @@
+- The use of `sourceRoot = "source";`, `sourceRoot = "source/subdir";`, and similar lines in package derivations using the default `unpackPhase` is deprecated as it requires `unpackPhase` to always produce a directory named "source". Use `sourceRoot = src.name`, `sourceRoot = "${src.name}/subdir";`, or `setSourceRoot = "sourceRoot=$(echo */subdir)";` or similar instead.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/ankisyncd.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/ankisyncd.md
new file mode 100644
index 000000000000..bfdbfb6a8e9f
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/ankisyncd.md
@@ -0,0 +1,3 @@
+- The module [services.ankisyncd](#opt-services.ankisyncd.package) has been switched to [anki-sync-server-rs](https://github.com/ankicommunity/anki-sync-server-rs) from the old python version, which was difficult to update, had not been updated in a while, and did not support recent versions of anki.
+Unfortunately all servers supporting new clients (newer version of anki-sync-server, anki's built in sync server and this new rust package) do not support the older sync protocol that was used in the old server, so such old clients will also need updating and in particular the anki package in nixpkgs is also being updated in this release.
+The module update takes care of the new config syntax and the data itself (user login and cards) are compatible, so users of the module will be able to just log in again after updating both client and server without any extra action.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/boot_bcache_enable.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/boot_bcache_enable.md
new file mode 100644
index 000000000000..66d343bd37d0
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/boot_bcache_enable.md
@@ -0,0 +1 @@
+- New `boot.bcache.enable` (default enabled) allows completely removing `bcache` mount support.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/boot_initrd_network_udhcp_enable.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/boot_initrd_network_udhcp_enable.md
new file mode 100644
index 000000000000..044557f342d4
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/boot_initrd_network_udhcp_enable.md
@@ -0,0 +1 @@
+- `boot.initrd.network.udhcp.enable` allows control over dhcp during stage 1 regardless of what `networking.useDHCP` is set to.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/buildgomodule.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/buildgomodule.md
new file mode 100644
index 000000000000..414671102863
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/buildgomodule.md
@@ -0,0 +1 @@
+- `buildGoModule` `go-modules` attrs have been renamed to `goModules`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/cawbird.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/cawbird.md
new file mode 100644
index 000000000000..6316d9a832e3
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/cawbird.md
@@ -0,0 +1 @@
+- The `cawbird` package is dropped from nixpkgs, as it got broken by the Twitter API closing down and has been abandoned upstream.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/cinnamon.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/cinnamon.md
new file mode 100644
index 000000000000..bfa133ff9ced
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/cinnamon.md
@@ -0,0 +1 @@
+- The Cinnamon module now enables XDG desktop integration by default. If you are experiencing collisions related to xdg-desktop-portal-gtk you can safely remove `xdg.portal.extraPortals = [ pkgs.xdg-desktop-portal-gtk ];` from your NixOS configuration.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/desktops.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/desktops.md
new file mode 100644
index 000000000000..2302fcd4fe73
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/desktops.md
@@ -0,0 +1,9 @@
+- GNOME, Pantheon, Cinnamon module no longer forces Qt applications to use Adwaita style since it was buggy and is no longer maintained upstream (specifically, Cinnamon now defaults to the gtk2 style instead, following the default in Linux Mint). If you still want it, you can add the following options to your configuration but it will probably be eventually removed:
+
+  ```nix
+  qt = {
+    enable = true;
+    platformTheme = "gnome";
+    style = "adwaita";
+  };
+  ```
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/docbook.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/docbook.md
new file mode 100644
index 000000000000..200c530f4486
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/docbook.md
@@ -0,0 +1 @@
+- DocBook option documentation is no longer supported, all module documentation now uses markdown.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/dockertools_buildimage.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/dockertools_buildimage.md
new file mode 100644
index 000000000000..2b796282f27d
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/dockertools_buildimage.md
@@ -0,0 +1 @@
+- `dockerTools.buildImage`, `dockerTools.buildLayeredImage` and `dockerTools.streamLayeredImage` now use `lib.makeOverridable` to allow `dockerTools`-based images to be customized more efficiently at the nix-level.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/externalplugins.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/externalplugins.md
new file mode 100644
index 000000000000..53a77de6f493
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/externalplugins.md
@@ -0,0 +1,17 @@
+- CoreDNS can now be built with external plugins by overriding `externalPlugins` and `vendorHash` arguments like this:
+
+  ```
+  services.coredns = {
+    enable = true;
+    package = pkgs.coredns.override {
+      externalPlugins = [
+        {name = "fanout"; repo = "github.com/networkservicemesh/fanout"; version = "v1.9.1";}
+      ];
+      vendorHash = "<SRI hash>";
+    };
+  };
+  ```
+
+  To get the necessary SRI hash, set `vendorHash = "";`. The build will fail and produce the correct `vendorHash` in the error message.
+
+  If you use this feature, updates to CoreDNS may require updating `vendorHash` by following these steps again.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fontconfig.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fontconfig.md
new file mode 100644
index 000000000000..d8cbb2265223
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fontconfig.md
@@ -0,0 +1 @@
+- `fontconfig` now defaults to using greyscale antialiasing instead of subpixel antialiasing because of a [recommendation from one of the downstreams](https://gitlab.freedesktop.org/fontconfig/fontconfig/-/issues/337). You can change this value by configuring [](#opt-fonts.fontconfig.subpixel.rgba) accordingly.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fonts_fonts.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fonts_fonts.md
new file mode 100644
index 000000000000..43fcabf47583
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fonts_fonts.md
@@ -0,0 +1 @@
+- The `fonts.fonts` and `fonts.enableDefaultFonts` options have been renamed to `fonts.packages` and `fonts.enableDefaultPackages` respectively.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fusuma.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fusuma.md
new file mode 100644
index 000000000000..43eac302053c
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/fusuma.md
@@ -0,0 +1 @@
+- `fusuma` now enables the following plugins: [appmatcher](https://github.com/iberianpig/fusuma-plugin-appmatcher), [keypress](https://github.com/iberianpig/fusuma-plugin-keypress), [sendkey](https://github.com/iberianpig/fusuma-plugin-sendkey), [tap](https://github.com/iberianpig/fusuma-plugin-tap) and [wmctrl](https://github.com/iberianpig/fusuma-plugin-wmctrl).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/hardware_nvidia.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/hardware_nvidia.md
new file mode 100644
index 000000000000..74c47942933c
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/hardware_nvidia.md
@@ -0,0 +1 @@
+- `hardware.nvidia` gained `datacenter` options for enabling NVIDIA Data Center drivers and configuration of NVLink/NVSwitch topologies through `nv-fabricmanager`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/jq.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/jq.md
new file mode 100644
index 000000000000..218d6630c458
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/jq.md
@@ -0,0 +1 @@
+- `jq` was updated to 1.7, its [first release in 5 years](https://github.com/jqlang/jq/releases/tag/jq-1.7).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/mariadb.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/mariadb.md
new file mode 100644
index 000000000000..024b7d7568bc
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/mariadb.md
@@ -0,0 +1 @@
+- The MariaDB C client library was upgraded from 3.2.x to 3.3.x. It is recommended to review the [upstream release notes](https://mariadb.com/kb/en/mariadb-connector-c-33-release-notes/).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/mattermost.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/mattermost.md
new file mode 100644
index 000000000000..585744188c32
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/mattermost.md
@@ -0,0 +1,4 @@
+- Mattermost has been upgraded to extended support version 8.1 as the previously
+  packaged extended support version 7.8 is [reaching end of life](https://docs.mattermost.com/upgrade/extended-support-release.html).
+  Migration may take some time, see the [changelog](https://docs.mattermost.com/install/self-managed-changelog.html#release-v8-1-extended-support-release)
+  and [important upgrade notes](https://docs.mattermost.com/upgrade/important-upgrade-notes.html).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/networking_nftables1.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/networking_nftables1.md
new file mode 100644
index 000000000000..f73239956896
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/networking_nftables1.md
@@ -0,0 +1,2 @@
+- `networking.nftables` is no longer flushing all rulesets on every reload.
+  Use `networking.nftables.flushRuleset = true;` to get back the old behaviour.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/networking_nftables2.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/networking_nftables2.md
new file mode 100644
index 000000000000..37e12e8f5010
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/networking_nftables2.md
@@ -0,0 +1,2 @@
+- `networking.nftables` now has the option `networking.nftables.table.<table>` to create tables
+  and have them be updated atomically, instead of flushing the ruleset.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/opensnitch.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/opensnitch.md
new file mode 100644
index 000000000000..997c9e5043b6
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/opensnitch.md
@@ -0,0 +1 @@
+- The application firewall `opensnitch` now uses the process monitor method eBPF as default as recommended by upstream. The method can be changed with the setting [services.opensnitch.settings.ProcMonitorMethod](#opt-services.opensnitch.settings.ProcMonitorMethod).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/pkgs_nextcloud27.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/pkgs_nextcloud27.md
new file mode 100644
index 000000000000..caf7a2d1f868
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/pkgs_nextcloud27.md
@@ -0,0 +1,5 @@
+- The latest available version of Nextcloud is v27 (available as `pkgs.nextcloud27`). The installation logic is as follows:
+  - If [`services.nextcloud.package`](#opt-services.nextcloud.package) is specified explicitly, this package will be installed (**recommended**)
+  - If [`system.stateVersion`](#opt-system.stateVersion) is >=23.11, `pkgs.nextcloud27` will be installed by default.
+  - If [`system.stateVersion`](#opt-system.stateVersion) is >=23.05, `pkgs.nextcloud26` will be installed by default.
+  - Please note that an upgrade from v25 (or older) to v27 directly is not possible. Please upgrade to `nextcloud26` (or earlier) first. Nextcloud prohibits skipping major versions while upgrading. You can upgrade by declaring [`services.nextcloud.package = pkgs.nextcloud26;`](options.html#opt-services.nextcloud.package).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/pkgs_openvpn3.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/pkgs_openvpn3.md
new file mode 100644
index 000000000000..1e8ede873a17
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/pkgs_openvpn3.md
@@ -0,0 +1 @@
+- `pkgs.openvpn3` now optionally supports systemd-resolved. `programs.openvpn3` will automatically enable systemd-resolved support if `config.services.resolved.enable` is enabled.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/programs_gnupg.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/programs_gnupg.md
new file mode 100644
index 000000000000..07d448e63a33
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/programs_gnupg.md
@@ -0,0 +1 @@
+- `programs.gnupg` now has the option `agent.settings` to set verbatim config values in `/etc/gnupg/gpg-agent.conf`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/programs_gnupg_agent_pinentryflavor.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/programs_gnupg_agent_pinentryflavor.md
new file mode 100644
index 000000000000..8a8ed5bbf0d0
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/programs_gnupg_agent_pinentryflavor.md
@@ -0,0 +1 @@
+- `programs.gnupg.agent.pinentryFlavor` is now set in `/etc/gnupg/gpg-agent.conf`, and will no longer take precedence over a `pinentry-program` set in `~/.gnupg/gpg-agent.conf`.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/security_acme.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/security_acme.md
new file mode 100644
index 000000000000..69c5a10be604
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/security_acme.md
@@ -0,0 +1 @@
+- Certificate generation via the `security.acme` now limits the concurrent number of running certificate renewals and generation jobs, to avoid spiking resource usage when processing many certificates at once. The limit defaults to *5* and can be adjusted via `maxConcurrentRenewals`. Setting it to *0* disables the limits altogether.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/security_sudo.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/security_sudo.md
new file mode 100644
index 000000000000..ebd24eca7383
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/security_sudo.md
@@ -0,0 +1,5 @@
+- `security.sudo` now provides two extra options, that do not change the
+  module's default behaviour:
+  - `defaultOptions` controls the options used for the default rules;
+  - `keepTerminfo` controls whether `TERMINFO` and `TERMINFO_DIRS` are preserved
+    for `root` and the `wheel` group.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_calibre-server.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_calibre-server.md
new file mode 100644
index 000000000000..2f0b57246048
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_calibre-server.md
@@ -0,0 +1 @@
+- The module `services.calibre-server` has new options to configure the `host`, `port`, `auth.enable`, `auth.mode` and `auth.userDb` path, see [#216497](https://github.com/NixOS/nixpkgs/pull/216497/) for more details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_fail2ban_jails.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_fail2ban_jails.md
new file mode 100644
index 000000000000..8cc415016c6b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_fail2ban_jails.md
@@ -0,0 +1 @@
+- `services.fail2ban.jails` can now be configured with attribute sets defining settings and filters instead of lines. The stringed options `daemonConfig` and `extraSettings` have respectively been replaced by `daemonSettings` and `jails.DEFAULT.settings` which use attribute sets.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_github-runner.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_github-runner.md
new file mode 100644
index 000000000000..1666bac16d60
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_github-runner.md
@@ -0,0 +1 @@
+- `services.github-runner` / `services.github-runners.<name>` gained the option `nodeRuntimes`. The option defaults to `[ "node20" ]`, i.e., the service supports Node.js 20 GitHub Actions only. The list of Node.js versions accepted by `nodeRuntimes` tracks the versions the upstream GitHub Actions runner supports. See [#249103](https://github.com/NixOS/nixpkgs/pull/249103) for details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_influxdb2.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_influxdb2.md
new file mode 100644
index 000000000000..77831c40128d
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_influxdb2.md
@@ -0,0 +1 @@
+- `services.influxdb2` now supports doing an automatic initial setup and provisioning of users, organizations, buckets and authentication tokens, see [#249502](https://github.com/NixOS/nixpkgs/pull/249502) for more details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_matrix-synapse.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_matrix-synapse.md
new file mode 100644
index 000000000000..2f6fdb60a3b8
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_matrix-synapse.md
@@ -0,0 +1 @@
+- `services.matrix-synapse` has new options to configure worker processes for matrix-synapse using [`services.matrix-synapse.workers`](#opt-services.matrix-synapse.workers). It's also now possible to configure a local redis server using [`services.matrix-synapse.configureRedisLocally`](#opt-services.matrix-synapse.configureRedisLocally).
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_mbpfan.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_mbpfan.md
new file mode 100644
index 000000000000..4e904df498a7
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_mbpfan.md
@@ -0,0 +1 @@
+- The module `services.mbpfan` now has the option `aggressive` enabled by default for better heat moderation. You can disable it for upstream defaults.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_nginx.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_nginx.md
new file mode 100644
index 000000000000..9604bc3bdc38
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_nginx.md
@@ -0,0 +1 @@
+- `services.nginx` gained a `defaultListen` option at server-level with support for PROXY protocol listeners, also `proxyProtocol` is now exposed in `services.nginx.virtualHosts.<name>.listen` option. It is now possible to run PROXY listeners and non-PROXY listeners at a server-level, see [#213510](https://github.com/NixOS/nixpkgs/pull/213510/) for more details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_prometheus_exporters1.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_prometheus_exporters1.md
new file mode 100644
index 000000000000..7d89c8245c7b
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_prometheus_exporters1.md
@@ -0,0 +1 @@
+- `services.prometheus.exporters` has a new exporter to monitor electrical power consumption based on PowercapRAPL sensor called [Scaphandre](https://github.com/hubblo-org/scaphandre), see [#239803](https://github.com/NixOS/nixpkgs/pull/239803) for more details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_prometheus_exporters2.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_prometheus_exporters2.md
new file mode 100644
index 000000000000..e6d140bf4b39
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_prometheus_exporters2.md
@@ -0,0 +1 @@
+- `services.prometheus.exporters` has a new [exporter](https://github.com/hipages/php-fpm_exporter) to monitor PHP-FPM processes, see [#240394](https://github.com/NixOS/nixpkgs/pull/240394) for more details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_restic_backups.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_restic_backups.md
new file mode 100644
index 000000000000..9a06d25a8657
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_restic_backups.md
@@ -0,0 +1 @@
+- `services.restic.backups` now adds wrapper scripts to your system path, which set the same environment variables as the service, so restic operations can easily be run from the command line. This behavior can be disabled by setting `createWrapper` to `false`, per backup configuration.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_searx.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_searx.md
new file mode 100644
index 000000000000..604ec82b163a
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/services_searx.md
@@ -0,0 +1 @@
+- New options were added to `services.searx` for better SearXNG support, including options for the built-in rate limiter and bot protection and automatically configuring a local redis server.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/suricata.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/suricata.md
new file mode 100644
index 000000000000..3e6c2a4089f9
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/suricata.md
@@ -0,0 +1 @@
+- Suricata was upgraded from 6.0 to 7.0 and no longer considers HTTP/2 support as experimental, see [upstream release notes](https://forum.suricata.io/t/suricata-7-0-0-released/3715) for more details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/virtualisation_vlans.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/virtualisation_vlans.md
new file mode 100644
index 000000000000..6581dc4b8d43
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/virtualisation_vlans.md
@@ -0,0 +1 @@
+- A new option was added to the virtualisation module that enables specifying explicitly named network interfaces in QEMU VMs. The existing `virtualisation.vlans` is still supported for cases where the name of the network interface is irrelevant.
diff --git a/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/wraphelm.md b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/wraphelm.md
new file mode 100644
index 000000000000..41ada10a4855
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/sections/other-changes/wraphelm.md
@@ -0,0 +1 @@
+- `wrapHelm` now exposes `passthru.pluginsDir` which can be passed to `helmfile`. For convenience, a top-level package `helmfile-wrapped` has been added, which inherits `passthru.pluginsDir` from `kubernetes-helm-wrapped`. See [#217768](https://github.com/NixOS/nixpkgs/issues/217768) for details.
diff --git a/nixos/doc/manual/release-notes/rl-2311/utils/generate-release-notes.nix b/nixos/doc/manual/release-notes/rl-2311/utils/generate-release-notes.nix
new file mode 100644
index 000000000000..32270bedbf2d
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/utils/generate-release-notes.nix
@@ -0,0 +1,86 @@
+{ pkgs ? import <nixpkgs> { }
+, releaseNotesSectionsRoot ? ../sections
+, meta ? import ./meta
+, debug ? false
+}:
+let
+  inherit (pkgs) lib;
+  inherit (lib) concat concatStringsSep mapAttrsToList subtractLists;
+
+  checkSectionContentsOrder = root: sectionId: metaContents:
+    let
+      sectionDir = "${root}/${sectionId}";
+      dirContents = (mapAttrsToList
+        (name: _: name)
+        (builtins.readDir sectionDir));
+
+      missingMetaContents = subtractLists dirContents metaContents;
+      missingDirContents = subtractLists metaContents dirContents;
+      orderedDirContents = subtractLists missingMetaContents metaContents;
+      orderedSectionContents = concat orderedDirContents missingDirContents;
+
+      dirFeedback = concatStringsSep "" [
+        "Files without meta ordering inside "
+        "'${sectionId}' directory: "
+        "[ \"${concatStringsSep "\"  \"" missingDirContents}\" ]"
+      ];
+      metaFeedback = concatStringsSep "" [
+        "Files not found inside "
+        "'${sectionId}' directory: "
+        "[ \"${concatStringsSep "\" \"" missingMetaContents}\" ]"
+      ];
+    in
+    lib.warnIf
+      (debug && missingDirContents != [ ])
+      dirFeedback
+      (lib.warnIf
+        (debug && missingMetaContents != [ ])
+        metaFeedback
+        orderedSectionContents);
+
+  sectionContent = root: sectionId: orderedSectionContents:
+    let
+      sectionDir = "${root}/${sectionId}";
+    in
+    builtins.concatStringsSep
+      "\n"
+      (lib.lists.forEach
+        orderedSectionContents
+        (name: (builtins.readFile "${sectionDir}/${name}")));
+
+  notes-content =
+    let
+      generateSection = section:
+        let
+          orderedContents = checkSectionContentsOrder
+            releaseNotesSectionsRoot
+            section.id
+            section.meta;
+        in
+        [
+          "${section.title}\n"
+          (sectionContent
+            releaseNotesSectionsRoot
+            section.id
+            orderedContents)
+        ];
+    in
+    builtins.concatStringsSep
+      "\n"
+      (lib.lists.flatten [
+        "${meta.title}\n"
+        (lib.lists.forEach
+          meta.sections
+          (section: (generateSection section)))
+      ]);
+
+in
+builtins.trace
+  "Generating release notes"
+  pkgs.runCommand "generate-release-notes" { }
+    ''
+      mkdir $out
+      cat > $out/${meta.rl-filename} << 'EOF'
+      ${notes-content}
+      EOF
+    ''
diff --git a/nixos/doc/manual/release-notes/rl-2311/utils/meta/default.nix b/nixos/doc/manual/release-notes/rl-2311/utils/meta/default.nix
new file mode 100644
index 000000000000..75416e63d3f9
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/utils/meta/default.nix
@@ -0,0 +1,31 @@
+{
+  rl-filename = "rl-2311.section.md";
+  title = "# Release 23.11 (“Tapir”, 2023.11/??) {#sec-release-23.11}";
+  sections = [
+    rec {
+      id = "highlights";
+      title = "## Highlights {#sec-release-23.11-highlights}";
+      meta = import (./. + "/${id}.nix");
+    }
+    rec {
+      id = "new-services";
+      title = "## New Services {#sec-release-23.11-new-services}";
+      meta = import (./. + "/${id}.nix");
+    }
+    rec {
+      id = "incompatibilities";
+      title = "## Backward Incompatibilities {#sec-release-23.11-incompatibilities}";
+      meta = import (./. + "/${id}.nix");
+    }
+    rec {
+      id = "other-changes";
+      title = "## Other Notable Changes {#sec-release-23.11-notable-changes}";
+      meta = import (./. + "/${id}.nix");
+    }
+    rec {
+      id = "nixpkgs-internals";
+      title = "## Nixpkgs internals {#sec-release-23.11-nixpkgs-internals}";
+      meta = import (./. + "/${id}.nix");
+    }
+  ];
+}
diff --git a/nixos/doc/manual/release-notes/rl-2311/utils/meta/highlights.nix b/nixos/doc/manual/release-notes/rl-2311/utils/meta/highlights.nix
new file mode 100644
index 000000000000..a2c1523efa1e
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/utils/meta/highlights.nix
@@ -0,0 +1,10 @@
+[
+  "foundation.md"
+  "hostapd.md"
+  "lxd.md"
+  "nixos-rebuild.md"
+  "systemd.md"
+  "sudo-rs.md"
+  "rocm.md"
+  "users.md"
+]
diff --git a/nixos/doc/manual/release-notes/rl-2311/utils/meta/incompatibilities.nix b/nixos/doc/manual/release-notes/rl-2311/utils/meta/incompatibilities.nix
new file mode 100644
index 000000000000..44c49e947025
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/utils/meta/incompatibilities.nix
@@ -0,0 +1,81 @@
+[
+  "network-online_target.md"
+  "boot_loader_raspberrypi.md"
+  "python3_pkgs_sequoia.md"
+  "writetextfile.md"
+  "clonehero.md"
+  "services_hostapd.md"
+  "python3_pkgs_fetchpypi.md"
+  "pass.md"
+  "services_knot.md"
+  "mu.md"
+  "mariadb.md"
+  "getent.md"
+  "hashedpassword.md"
+  "services_ananicy_extrarules.md"
+  "buildvimpluginfrom2nix.md"
+  "jack_.md"
+  "matrix-synapse.md"
+  "netbox.md"
+  "etcd.md"
+  "gitlab.md"
+  "consul.md"
+  "llvmpackages_rocm.md"
+  "hip.md"
+  "clang-ocl.md"
+  "himalaya.md"
+  "nix-prefetch-git.md"
+  "null.md"
+  "services_nextcloud_phpoptions.md"
+  "php80.md"
+  "php-default.md"
+  "graalvm-ce.md"
+  "graalcepackages_graalpy.md"
+  "isc-dhcp.md"
+  "prometheus-unbound-exporter.md"
+  "odoo.md"
+  "varnish.md"
+  "util-linux.md"
+  "services_keyd.md"
+  "baloo.md"
+  "services_ddclient.md"
+  "vlock.md"
+  "systemd-makefs.md"
+  "systemd-growfs.md"
+  "systemd-run.md"
+  "services_vaultwarden_config.md"
+  "services_lemmy_settings_federation.md"
+  "pict-rs.md"
+  "haskellpackages.md"
+  "spamassassin.md"
+  "nano.md"
+  "programs_nano_nanorc.md"
+  "services_outline_sequelizearguments.md"
+  "cloud-sql-proxy1.md"
+  "woodpecker-.md"
+  "services_caddy_enablereload.md"
+  "stateversion.md"
+  "go-ethereum.md"
+  "aseprite-unfree.md"
+  "kops.md"
+  "pharo.md"
+  "emacs29.md"
+  "emacs-macport.md"
+  "services_networking_networkmanager_enablefccunlock.md"
+  "html-proofer.md"
+  "kratos.md"
+  "hail.md"
+  "noto-fonts-emoji.md"
+  "cloud-sql-proxy2.md"
+  "pash.md"
+  "security_sudo_extrarules.md"
+  "services_xserver_xkb.md"
+  "networking_networkmanager_firewallbackend.md"
+  "lib_lists_foldl'.md"
+  "lib_attrsets_foldlattrs.md"
+  "rome.md"
+  "services_mtr-exporter_target.md"
+  "nixpkgs_config.md"
+  "service_borgmatic_settings_location.md"
+  "dagger.md"
+]
diff --git a/nixos/doc/manual/release-notes/rl-2311/utils/meta/new-services.nix b/nixos/doc/manual/release-notes/rl-2311/utils/meta/new-services.nix
new file mode 100644
index 000000000000..4cc9ad15ee94
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/utils/meta/new-services.nix
@@ -0,0 +1,37 @@
+[
+  "mchprs.md"
+  "acme-dns.md"
+  "frp.md"
+  "avoid-merge-conflict.md"
+  "river.md"
+  "wayfire.md"
+  "mautrix-whatsapp.md"
+  "hddfancontrol.md"
+  "gotosocial.md"
+  "castopod.md"
+  "typesense.md"
+  "ns-usbloader.md"
+  "mobilizon.md"
+  "anuko-time-tracker.md"
+  "prometheus-mysql-exporter.md"
+  "librenms.md"
+  "sitespeed-io.md"
+  "stalwart-mail.md"
+  "jool.md"
+  "apache-guacamole.md"
+  "pgbouncer.md"
+  "trust-dns.md"
+  "osquery.md"
+  "ebusd.md"
+  "systemd-sysupdate.md"
+  "eris-server.md"
+  "infiniband.md"
+  "honk.md"
+  "ferretdb.md"
+  "nncp.md"
+  "tuxedo-rs.md"
+  "audiobookshelf.md"
+  "zitadel.md"
+  "netclient.md"
+  "trunk-ng.md"
+]
diff --git a/nixos/doc/manual/release-notes/rl-2311/utils/meta/nixpkgs-internals.nix b/nixos/doc/manual/release-notes/rl-2311/utils/meta/nixpkgs-internals.nix
new file mode 100644
index 000000000000..d877d2ca7ac2
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/utils/meta/nixpkgs-internals.nix
@@ -0,0 +1,10 @@
+[
+  "unpackphase.md"
+  "django.md"
+  "qemu-vm_nix1.md"
+  "python3_pkgs_flitbuildhook.md"
+  "extend.md"
+  "qemu-vm_nix2.md"
+  "electron.md"
+  "teleport.md"
+]
diff --git a/nixos/doc/manual/release-notes/rl-2311/utils/meta/other-changes.nix b/nixos/doc/manual/release-notes/rl-2311/utils/meta/other-changes.nix
new file mode 100644
index 000000000000..c23a2080d880
--- /dev/null
+++ b/nixos/doc/manual/release-notes/rl-2311/utils/meta/other-changes.nix
@@ -0,0 +1,42 @@
+[
+  "cinnamon.md"
+  "desktops.md"
+  "fontconfig.md"
+  "pkgs_nextcloud27.md"
+  "services_searx.md"
+  "jq.md"
+  "virtualisation_vlans.md"
+  "docbook.md"
+  "buildgomodule.md"
+  "fonts_fonts.md"
+  "pkgs_openvpn3.md"
+  "services_fail2ban_jails.md"
+  "opensnitch.md"
+  "ankisyncd.md"
+  "services_matrix-synapse.md"
+  "services_nginx.md"
+  "services_restic_backups.md"
+  "services_prometheus_exporters1.md"
+  "mariadb.md"
+  "services_calibre-server.md"
+  "mattermost.md"
+  "services_prometheus_exporters2.md"
+  "services_github-runner.md"
+  "programs_gnupg_agent_pinentryflavor.md"
+  "programs_gnupg.md"
+  "dockertools_buildimage.md"
+  "services_influxdb2.md"
+  "wraphelm.md"
+  "boot_initrd_network_udhcp_enable.md"
+  "suricata.md"
+  "networking_nftables2.md"
+  "networking_nftables1.md"
+  "cawbird.md"
+  "hardware_nvidia.md"
+  "security_acme.md"
+  "boot_bcache_enable.md"
+  "services_mbpfan.md"
+  "security_sudo.md"
+  "externalplugins.md"
+  "fusuma.md"
+]
