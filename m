From: "stianlagstad" <stianlagstad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: igv: "No GSettings schemas are installed on the system" error when opening file dialog
Date: Sun, 26 Nov 2023 18:54:53 +0000
Message-ID: <270226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/270226
X-GitHub-Login: stianlagstad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The IGV package freezes and crashed when a file dialog should open (open file, save as, etc.).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install igv: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/science/biology/igv/default.nix
2. Open igv
3. Click "File" -> "Load from File.."
4. The application crashes

### Expected behavior
The file dialog should open and allow me to open a file.

### Screenshots
If I open igv through the terminal, then this error is shown:
```
(java:13899): GLib-GIO-ERROR **: 19:51:57.120: No GSettings schemas are installed on the system
```

### Additional context
This error is the same as previously reported issues for other application, e.g. https://github.com/NixOS/nixpkgs/issues/181500. I'll shortly open a PR with the same fix.

### Notify maintainers
I'll rather do that in the PR with the fix.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.61, NixOS, 23.11 (Tapir), 23.11.20231104.85f1ba3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - channels(stian): `"home-manager"`
 - channels(root): `"home-manager-21.11.tar.gz, nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

### Priorities
NA

---
GitHub: https://github.com/NixOS/nixpkgs/issues/270226
