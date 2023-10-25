From: "jakimfett" <jakimfett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Jami (QT): GLib-GIO-ERROR - No GSettings schemas
Date: Wed, 25 Oct 2023 17:42:49 +0000
Message-ID: <263383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/263383
X-GitHub-Login: jakimfett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The Jami client crashes with this error:
`GLib-GIO-ERROR : No GSettings schemas are installed on the system`

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Jami via `nix-env -i jami`
2. Run Jami: `jami`
3. Jami crashes with error.

### Expected behavior
The Jami client should load as expected.

### Additional context
Found references to how to make this work, unsure which if any are workable approaches:
 - https://discourse.nixos.org/t/failure-appimage-run-with-gsetting/4403/2
 - https://github.com/NixOS/nixpkgs/issues/181500

Error log:
```
Using Qt runtime version: 6.5.2
"notify server name: lxqt-notificationd, vendor: lxqt.org, version: 1.3.0, spec: 1.2"
"Using locale: en_US"
No accounts to migrate
Screen saver dbus interface:  "org.freedesktop.ScreenSaver"
Can't update current account info data for ""
Main window loaded using OpenGLRhi
NetworkManager client initialized, version:  1.42.8 , daemon running: yes , networking enabled: yes
primary network connection: <id truncated> default:  yes

(jami:5027): GLib-GIO-ERROR **: 10:31:21.371: No GSettings schemas are installed on the system
Trace/breakpoint trap (core dumped)

```
### Notify maintainers
@linsui

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[jakimfett@5trix:~/]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.56, NixOS, 23.05 (Stoat), 23.05.4172.bd1cde45c778`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - channels(root): `"nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/263383
