From: "mapperfr" <mapperfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: yabridgectl: could not find yabridge-host.exe
Date: Thu, 17 Apr 2025 13:25:49 +0000
Message-ID: <399465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/399465
X-GitHub-Login: mapperfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

The system doesn't seem to locate `yabridge-host.exe`. VSTs are not detected by DAWs (tried in Bitwig and Ardour).

### Steps to reproduce

I declared yabridge as follows:
```nix
    (yabridge.override { wine = wineWowPackages.waylandFull; })
    (yabridgectl.override { wine = wineWowPackages.waylandFull; })
```
Running `yabridgectl status` seems to find `yabridge-host.exe`:
```zsh
$ yabridgectl status
yabridge path: <auto>
VST2 location: '/home/jeremy/.vst/yabridge'
VST3 location: '/home/jeremy/.vst3/yabridge'
CLAP location: '/home/jeremy/.clap/yabridge'

libyabridge-chainloader-vst2.so: '/etc/profiles/per-user/jeremy/lib/libyabridge-chainloader-vst2.so' (64-bit)
libyabridge-chainloader-vst3.so: '/etc/profiles/per-user/jeremy/lib/libyabridge-chainloader-vst3.so' (64-bit)
libyabridge-chainloader-clap.so: '/etc/profiles/per-user/jeremy/lib/libyabridge-chainloader-clap.so' (64-bit)

yabridge-host.exe: '/etc/profiles/per-user/jeremy/bin/yabridge-host.exe'
yabridge-host-32.exe: '/etc/profiles/per-user/jeremy/bin/yabridge-host-32.exe'

/home/jeremy/.vst/
  Bitspeek.dll :: VST2, 64-bit, not yet synced
  Echobode.dll :: VST2, 64-bit, not yet synced
  Microtonic Multi.dll :: VST2, 64-bit, not yet synced
  Microtonic.dll :: VST2, 64-bit, not yet synced
  Permut8.dll :: VST2, 64-bit, not yet synced
  Synplant.dll :: VST2, 64-bit, not yet synced
```
But` yabridgectl sync` doesn't:
```zsh
$ yabridgectl sync        
Setting up VST2, VST3, and CLAP plugins using:
- /etc/profiles/per-user/jeremy/lib/libyabridge-chainloader-vst2.so
- /etc/profiles/per-user/jeremy/lib/libyabridge-chainloader-vst3.so
- /etc/profiles/per-user/jeremy/lib/libyabridge-chainloader-clap.so

Finished setting up 6 plugins (6 new), skipped 0 non-plugin .dll files

Warning: 'yabridge-host.exe' is not present in either '~/.local/share/yabridge' your login shell's search path. You may not have extracted yabridge's files to the
    correct location. See the readme's usage section for more details. Rerun this command to verify that the variable has been set correctly.

    https://github.com/robbert-vdh/yabridge#usage
```
Here's the ouput of `yabridge-host.exe`:
```zsh
$ yabridge-host.exe 
00f8:err:module:import_dll Library coml2.dll (which is needed by L"C:\\windows\\system32\\ole32.dll") not found
00f8:err:module:import_dll Library ole32.dll (which is needed by L"Z:\\etc\\profiles\\per-user\\jeremy\\bin\\yabridge-host.exe.so") not found
00f8:err:module:loader_init Importing dlls for L"Z:\\etc\\profiles\\per-user\\jeremy\\bin\\yabridge-host.exe.so" failed, status c0000135

$ 0074:err:system:NtUserChangeDisplaySettings Changing L"\\\\.\\DISPLAY1" display settings returned -2.
0074:err:explorer:initialize_display_settings Failed to initialize registry display settings for L"\\\\.\\DISPLAY1".
```
### Expected behaviour

The system should locate`yabridge-host.exe`.

### Screenshots

_No response_

### Relevant log output
```console

```
### Additional context

_No response_

### System metadata

Output of `nix shell nixpkgs#nix-info -c nix-info -m` (Flake-only setup):
```zsh
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.21, NixOS, 25.05 (Warbler), 25.05.20250405.42a1c96`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.13`
 - channels(root): `""`
 - nixpkgs: `not found`
```
### Notify maintainers

@kira-bruneau
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/399465
