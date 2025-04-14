From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.systems: deprecate `==` comparison between elaborated platforms
Date: Mon, 14 Apr 2025 02:35:49 +0000
Message-ID: <380005.c2800325705@nixpkgs.nixlore.dev>
In-Reply-To: <380005@nixpkgs.nixlore.dev>
References: <380005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380005#issuecomment-2800325705
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 380005`

---
### `x86_64-linux`

  :fast_forward: 2 packages marked as broken and skipped:

- cura
- netbox_3_7

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 53 packages failed to build:

- litellm
- litellm.dist
- netbox (netbox_4_2)
- netbox_4_1
- octoprint
- octoprint.dist
- peering-manager
- python312Packages.django-rq
- python312Packages.django-rq.dist
- python312Packages.netbox-attachments
- python312Packages.netbox-attachments.dist
- python312Packages.netbox-bgp
- python312Packages.netbox-bgp.dist
- python312Packages.netbox-contract
- python312Packages.netbox-contract.dist
- python312Packages.netbox-documents
- python312Packages.netbox-documents.dist
- python312Packages.netbox-floorplan-plugin
- python312Packages.netbox-floorplan-plugin.dist
- python312Packages.netbox-interface-synchronization
- python312Packages.netbox-interface-synchronization.dist
- python312Packages.netbox-napalm-plugin
- python312Packages.netbox-napalm-plugin.dist
- python312Packages.netbox-plugin-prometheus-sd
- python312Packages.netbox-plugin-prometheus-sd.dist
- python312Packages.netbox-qrcode
- python312Packages.netbox-qrcode.dist
- python312Packages.netbox-reorder-rack
- python312Packages.netbox-reorder-rack.dist
- python312Packages.netbox-routing
- python312Packages.netbox-routing.dist
- python312Packages.netbox-topology-views
- python312Packages.netbox-topology-views.dist
- python312Packages.rq
- python312Packages.rq.dist
- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python313Packages.netbox-bgp
- python313Packages.netbox-bgp.dist
- python313Packages.netbox-documents
- python313Packages.netbox-documents.dist
- python313Packages.netbox-interface-synchronization
- python313Packages.netbox-interface-synchronization.dist
- python313Packages.netbox-plugin-prometheus-sd
- python313Packages.netbox-plugin-prometheus-sd.dist
- python313Packages.netbox-qrcode
- python313Packages.netbox-qrcode.dist
- python313Packages.netbox-reorder-rack
- python313Packages.netbox-reorder-rack.dist
- python313Packages.netbox-routing
- python313Packages.netbox-routing.dist
- recon-ng
- recon-ng.dist

  :white_check_mark: 44 packages built:

- alerta-server
- alerta-server.dist
- frigate
- gns3-gui
- gns3-gui.dist
- gns3-server
- gns3-server.dist
- kdePackages.drkonqi
- kdePackages.drkonqi.debug
- kdePackages.drkonqi.dev
- kdePackages.drkonqi.devtools
- ledfx
- ledfx.dist
- matrix-synapse
- matrix-synapse-plugins.matrix-synapse-ldap3
- matrix-synapse-plugins.matrix-synapse-ldap3.dist
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam
- matrix-synapse-plugins.matrix-synapse-mjolnir-antispam.dist
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider
- matrix-synapse-plugins.matrix-synapse-s3-storage-provider.dist
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth
- matrix-synapse-plugins.matrix-synapse-shared-secret-auth.dist
- matrix-synapse-unwrapped
- matrix-synapse-unwrapped.dist
- moodle-dl
- moodle-dl.dist
- mozphab
- mozphab.dist
- nixpkgs-manual
- notus-scanner (python312Packages.notus-scanner)
- notus-scanner.dist (python312Packages.notus-scanner.dist)
- ospd-openvas
- ospd-openvas.dist
- protonvpn-gui
- protonvpn-gui.dist
- python312Packages.proton-vpn-api-core
- python312Packages.proton-vpn-api-core.dist
- python312Packages.proton-vpn-network-manager
- python312Packages.proton-vpn-network-manager.dist
- python312Packages.sentry-sdk (python312Packages.sentry-sdk_1)
- python312Packages.sentry-sdk.dist (python312Packages.sentry-sdk_1.dist)
- skytemple
- skytemple.dist
- tribler

---

Looking through the build log, it seems these are the main underlying issues:
```sh
nix log /nix/store/8pgmy8z3v5xymr8f3v96dxzsjsmw7fc2-python3.12-wagtail-modeladmin-2.1.0.drv
nix log /nix/store/0w2h7xwsa49ix01kxwkmbx45drkp1kn6-python3.12-flask-limiter-3.12.drv
nix log /nix/store/2klhgk495kcjn957fgzmqis7xvlvlnjy-python3.12-dj-rest-auth-7.0.1.drv
nix log /nix/store/v11w67pwgngw0mjs1qp6iksb96ijz3dx-python3.12-dj-rest-auth-7.0.1.drv
nix log /nix/store/lac1m9cmwwwzxwim2i99bn43a0lhkhvp-python3.12-rq-2.2.drv
```
I believe the others are transitive failures.

I've bisected `python312Packages.wagtail-modeladmin` to #385104, while these are all bisected to #395862 (a staging merge):
- `python312Packages.flask-limiter`
- `python312Packages.dj-rest-auth`
- `python312Packages.rq`
