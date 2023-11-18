From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clamtk: crashes due to missing icon files
Date: Sat, 18 Nov 2023 00:53:35 +0000
Message-ID: <268203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/268203
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When executing `clamtk` with `nix run`, it complains that `Icon 'preferences-system' not present in theme breeze`.

Maybe the package needs to be wrapped with some environment variables set or patched against hard-coding or something.

### Steps To Reproduce

Steps to reproduce the behavior:
```console
❯ nix run github:NixOS/nixpkgs/nixos-unstable#clamtk
Gtk-Message: 08:37:15.170: Failed to load module "window-decorations-gtk-module"
Gtk-Message: 08:37:15.170: Failed to load module "colorreload-gtk-module"
Unable to read preferences! No such file or directory
Icon 'preferences-system' not present in theme breeze at /nix/store/wby9hkm3zllmlkqsxvn8fxszflx05wsa-perl5.38.0-Glib-Object-Introspection-0.049/lib/perl5/site_perl/5.38.0/x86_64-linux-thread-multi/Glib/Object/Introspection.pm line 67.
```
### Expected behavior
ClamTk runs with `nix run`.

### Screenshots
![Screenshot 2023-11-20 at 05-37-44 NixOS_nixpkgs issue #268203 clamtk crashes failing to find icon files 2023-11-19T21 26 01 00 00](https://github.com/NixOS/nixpkgs/assets/44064051/910735ee-62d2-417a-9ff7-b64b5724f4c3)

[![asciicast](https://asciinema.org/a/KU9eI2f2wQbBmnoPCNHbKHKxT.svg)](https://asciinema.org/a/KU9eI2f2wQbBmnoPCNHbKHKxT)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@jgarcia

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/268203
