From: "guttermonk" <guttermonk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Opensnitch starts maximized in Hyprland
Date: Sun, 10 Nov 2024 13:30:21 +0000
Message-ID: <354990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/354990
X-GitHub-Login: guttermonk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Opensnitch starts maximized in Hyprland on startup even with the `--background` flag set. My Hyprland config file has the following:
```
exec-once = [
  "QT_STYLE_OVERRIDE=kvantum opensnitch-ui --background"
];
```
If I kill opensnitch and reopen it in the CLI using the above command, it starts minimized (as expected) with the following output in terminal:
```
	 ~ OpenSnitch GUI - 1.6.5.1 ~
	protobuf: 4.24.4 - grpc: 1.62.2
--------------------------------------------------

gRPC Max Message Length: 8MiB
                  Bytes: 8388608
is new file, or IN MEMORY, setting initial schema version
setting schema version to: 3
setting schema version to: 3
Setting journal_mode:  OFF
Setting DB memory optimizations
schema version: 3
db schema is up to date
Loading translations: /nix/store/xbqhchpqcr7lvhc6z0a0jpfhzkshwq3d-opensnitch-ui-1.6.5.1/lib/python3.11/site-packages/opensnitch/utils/../i18n locale: en_US
using IPASN DB: /nix/store/znpyq3gj64pn9hsjq57p2ksbm31cmypb-python3.11-pyasn-1.6.2/lib/python3.11/site-packages/pyasn/data/ipasn_20140513_v12.dat.gz
Using server address: unix:///tmp/osui.sock auth type: simple
```

Other things I've tried - I tried adding `sleep 30;` before `QT_STYLE_OVERRIDE=kvantum opensnitch-ui --background` and then added the following to my hyprland config and tried rebooting again:
```
exec-once = [
        "sudo systemctl enable --now opensnitch"
        "sudo systemctl start opensnitch"
];
```
Also tried changing that to `opensnitchd` as suggested in the [wiki](https://github.com/evilsocket/opensnitch/wiki/Installation).

### Notify maintainers
@onny @stuebinm 

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.59, NixOS, 24.05 (Uakari), 24.05.20241107.83fb6c0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/store/l2v78vdd33hvyyy33w9zih2ss60k2yms-source`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/354990
