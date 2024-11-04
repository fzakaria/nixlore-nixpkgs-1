From: "name-snrl" <name-snrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openvpn3: v20 -> v23
Date: Mon, 04 Nov 2024 07:48:30 +0000
Message-ID: <326623.c2454019095@nixpkgs.nixlore.dev>
In-Reply-To: <326623@nixpkgs.nixlore.dev>
References: <326623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326623#issuecomment-2454019095
X-GitHub-Login: name-snrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JarvisCraft shouldn't this directory be created with `systemd.tmpfiles`?

```
Nov 03 23:25:11 t440s systemd[1]: Created slice Slice /system/dbus-:1.7-net.openvpn.v3.configuration.
Nov 03 23:25:11 t440s systemd[1]: Started dbus-:1.7-net.openvpn.v3.configuration@0.service.
Nov 03 23:25:11 t440s openvpn3-service-configmgr[3036]: openvpn3-linux v23 (openvpn3-service-configmgr)
Nov 03 23:25:11 t440s openvpn3-service-configmgr[3036]: OpenVPN core 3.git:unknown:unknown linux x86_64 64-bit
Nov 03 23:25:11 t440s openvpn3-service-configmgr[3036]: Copyright (C) 2012-2022 OpenVPN Inc. All rights reserved.
Nov 03 23:25:11 t440s openvpn3-service-configmgr[3036]: [ConfigurationManager] Cannot open state-dir directory '/etc/openvpn3/configs': No such file or directory
Nov 03 23:25:11 t440s systemd[1]: dbus-:1.7-net.openvpn.v3.configuration@0.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
Nov 03 23:25:11 t440s systemd[1]: dbus-:1.7-net.openvpn.v3.configuration@0.service: Failed with result 'exit-code'.
Nov 03 23:25:11 t440s systemd[1]: Started dbus-:1.7-net.openvpn.v3.configuration@1.service.
```
