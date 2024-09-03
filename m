From: "Diamondtroller" <Diamondtroller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `naps2`: App crashes trying to import files
Date: Tue, 03 Sep 2024 17:14:17 +0000
Message-ID: <339293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339293
X-GitHub-Login: Diamondtroller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Clicking `Import` button on the ribbon causes the app to freeze for a moment and then crash with `SIGABRT` signal.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch naps2
2. Click `Import` on the ribbon.

### Expected behavior
App not to crash and open the file picker after clicking `Import` button.

### Additional context
After enabling debug logging in naps2 I got this log:
```
2024-09-03 19:05:59.5221 108959 Gtk-WARNING: gtk_menu_attach_to_widget(): menu already attached to GtkImageMenuItem 
2024-09-03 19:05:59.5596 108959 Gtk-WARNING: gtk_menu_attach_to_widget(): menu already attached to GtkImageMenuItem 
2024-09-03 19:05:59.5607 108959 Gtk-WARNING: gtk_menu_attach_to_widget(): menu already attached to GtkImageMenuItem 
2024-09-03 19:05:59.5621 108959 Gtk-WARNING: gtk_menu_attach_to_widget(): menu already attached to GtkImageMenuItem 
2024-09-03 19:05:59.6311 108959 libnotify-WARNING: Failed to connect to proxy 
2024-09-03 19:06:00.9375 108959 GLib-GIO-ERROR: No GSettings schemas are installed on the system 
```
Seeing the GSettings error I looked around fixes and after finding `wrapGAppsHook` fix as mentioned on the wiki [here](https://wiki.nixos.org/wiki/Development_environment_with_nix-shell#No_GSettings_schemas_are_installed_on_the_system) and also checking out [Xournal++ package](https://github.com/NixOS/nixpkgs/blob/nixos-24.05/pkgs/applications/graphics/xournalpp/default.nix#L67), which is a gtk3 app too, I tried adding this line to `default.nix` of naps2:
```nix
  nativeBuildInputs = [ wrapGAppsHook3 ];
```
And it fixed the issue for me. I am unsure whether this should be only on Linux like it is in Xournal++ package. And the fix worked without `gsettings-desktop-schemas`, but maybe it should be included too.

### Notify maintainers
@eliandoran 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.05 (Uakari), 24.05.4469.6e99f2a27d60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-24.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/339293
