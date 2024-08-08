From: "s1n7ax" <s1n7ax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: hypr-dynamic-cursor hypr plugin path is incorrect
Date: Thu, 08 Aug 2024 07:09:39 +0000
Message-ID: <333174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333174
X-GitHub-Login: s1n7ax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I have following config in home manager to add `hypr-dynamic-cursors` plugin to hyprland.
```
  wayland.windowManager.hyprland = {
    enable = true;
    plugins = [ pkgs.hyprlandPlugins.hypr-dynamic-cursors ];
```
On generation, following is generated to hyprland config.
```
exec-once = /nix/store/j8l2v22xypah1srykhwjlkgwwgdxnnpw-dbus-1.14.10/bin/dbus-update-activation-environment --systemd DISPLAY HYPRLAND_INSTANCE_SIGNATURE WAYLAND_DISPLAY XDG_CURRENT_DESKTOP && systemctl --user stop hyprland-session.target && systemctl --user start hyprland-session.target
plugin=/nix/store/yg3xwyc9m6hhb9ayhcv64a3787s5w6ci-hypr-dynamic-cursors-0-unstable-2024-07-06/lib/libhypr-dynamic-cursors.so
$amod=SUPER_ALT
```
Path of the library is slightly different from the generated one

Expected library name is: `libhypr-dynamic-cursors.so`
However, actual is: `libdynamic-cursors.so`
```
~ on  main [!] 
❯ ls /nix/store/yg3xwyc9m6hhb9ayhcv64a3787s5w6ci-hypr-dynamic-cursors-0-unstable-2024-07-06/lib/libhypr-dynamic-cursors.so
"/nix/store/yg3xwyc9m6hhb9ayhcv64a3787s5w6ci-hypr-dynamic-cursors-0-unstable-2024-07-06/lib/libhypr-dynamic-cursors.so": No such file or directory (os error 2)

~ on  main [!] 
❯ ls /nix/store/yg3xwyc9m6hhb9ayhcv64a3787s5w6ci-hypr-dynamic-cursors-0-unstable-2024-07-06/lib/libdynamic-cursors.so     
.r-xr-xr-x 426k root root  1 Jan  1970 /nix/store/yg3xwyc9m6hhb9ayhcv64a3787s5w6ci-hypr-dynamic-cursors-0-unstable-2024-07-06/lib/libdynamic-cursors.so
```
### Screenshots

![image](https://github.com/user-attachments/assets/a75309fd-482d-498b-aeda-119b359e383a)

### Additional context
I'm using the unstable channel in home-manager
```
nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.43, NixOS, 24.05 (Uakari), 24.05.20240801.0540572`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(s1n7ax): `"home-manager, nixos-23.11"`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/0ma1jl6szmcx4pr9vsczrn7vw7f85b08-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333174
