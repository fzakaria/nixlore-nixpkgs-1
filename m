From: "ppom0" <ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: listmonk module: invalid systemd directives
Date: Wed, 22 Nov 2023 20:49:00 +0000
Message-ID: <269279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/269279
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

In systemd's logs:
```
Nov 21 23:50:33 musi systemd[1]: /etc/systemd/system/listmonk.service:13: Invalid device node path 'false', ignoring.
Nov 21 23:50:33 musi systemd[1]: /etc/systemd/system/listmonk.service:26: Unknown key name 'ProtectDevices' in section 'Service', ignoring.
Nov 21 23:50:33 musi systemd[1]: /etc/systemd/system/listmonk.service:37: Unknown key name 'SystemCallArchitecture' in section 'Service', ignoring.
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Enable listmonk
2. Watch systemd's logs


### Expected behavior

- Maybe `ProtectDevices` should be `PrivateDevices`?
- Maybe `SystemCallArchitecture` should be `SystemCallArchitectures`?
- Maybe `DeviceAllow` should be deleted? Quoting `systemd.resource-control (5)`: *When access to all physical devices should be disallowed, PrivateDevices= may be used instead.*

Thanks for this cool NixOS module by the way!

### Notify maintainers

@RaitoBezarius

---
GitHub: https://github.com/NixOS/nixpkgs/issues/269279
