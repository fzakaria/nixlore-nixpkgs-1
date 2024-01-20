From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Genymotion: Can't start android device - qemu libpixmin not found.
Date: Sat, 20 Jan 2024 05:05:20 +0000
Message-ID: <282225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/282225
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
 Can't start virtual device: qemu libpixmin not found.
`/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/qemu/x86_64/bin/qemu-system-x86_64: error while loading shared libraries: libpixman-1.so.0: cannot open shared object file: No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start Genymotion
2. Create any Android device
3. Start it

### Expected behavior
An android VM is started 

### Additional context
Here is log:
```
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] ==== STARTING PLAYER (pre-start) ====
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] Player version: "3.5.1" 20231004-7ab9f7e60c
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] args: ("/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/player", "--vm-name", "45e09fa4-f57c-4b12-a6c3-6f9f864ccced", "--resume")
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] Theme assetsUrl "qrc:/themes/default"
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] Loading "qemu" plugin
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] Constructing engine
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] Chipset: "AuthenticAMD"
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] CPUID 0x80000001 (AMD): ECX= "7ed8320b"
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] QEMU path: "/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/qemu/x86_64/bin/qemu-system-x86_64"
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] Initializing engine
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] Call: ("--version")
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [critical] [VMTools] Return code: 127
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [critical] [VMTools] Output command: "/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/qemu/x86_64/bin/qemu-system-x86_64: error while loading shared libraries: libpixman-1.so.0: cannot open shared object file: No such file or directory"
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [warning] [VMTools] 127 "/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/qemu/x86_64/bin/qemu-system-x86_64: error while loading shared libraries: libpixman-1.so.0: cannot open shared object file: No such file or directory\n" ""
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [critical] [VMTools] "/nix/store/44hbbqidq4v6jjy3vrvgc0sdzgkl1x0g-genymotion-3.5.1/libexec/genymotion/qemu/x86_64/bin/qemu-system-x86_64" --version failed.
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] VMX/SVM CPU availability: false
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] VM engine version: ""
2024-01-14T08:04:26+03:00 [Genymotion Player:149978] [debug] [VMTools] See no QEMU process with PID 149202
2024-01-14T08:04:26+03:00 [Genymotion:149928] [debug] Received remote message QMap(("endpoint", QVariant(QString, "setDeviceStatus"))("status", QVariant(QString, "BOOTING"))("uuid", QVariant(QString, "45e09fa4-f57c-4b12-a6c3-6f9f864ccced")))
2024-01-14T08:04:26+03:00 [Genymotion:149928] [info] setDeviceStatus "45e09fa4-f57c-4b12-a6c3-6f9f864ccced" DeviceListModel::Status::BOOTING
2024-01-14T08:04:34+03:00 [Genymotion:149928] [debug] Received remote message QMap(("endpoint", QVariant(QString, "setDeviceStatus"))("status", QVariant(QString, "OFF"))("uuid", QVariant(QString, "45e09fa4-f57c-4b12-a6c3-6f9f864ccced")))
2024-01-14T08:04:34+03:00 [Genymotion:149928] [info] setDeviceStatus "45e09fa4-f57c-4b12-a6c3-6f9f864ccced" DeviceListModel::Status::OFF

```

### Notify maintainers

@puffnfresh 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.10-zen1, NixOS, 24.05 (Uakari), 24.05.20240117.842d9d8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"nixos-23.05, nixpkgs"`
 - channels(casual): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/282225
