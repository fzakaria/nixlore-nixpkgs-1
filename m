From: "Felipe-9" <Felipe-9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cider-2: Blank screen when opening
Date: Sat, 03 May 2025 17:30:08 +0000
Message-ID: <403970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/403970
X-GitHub-Login: Felipe-9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

After donwloading and fixing the missing appimage when i open cider-2 all i get is a blankscreen.

### Steps to reproduce

Install cider with updated AppImage:
UPDATE: i discovered `overrideAttrs` which significantly simplifies the build and uses the original nixpkgs build.
```nix
home.packages [
  ## nix-store --add-fixed sha256 $HOME/Downloads/cider-linux-x64.AppImage; nix-hash --type sha256 --flat $HOME/Downloads/cider-linux-x64.AppImage | wl-copy
  (pkgs.cider-2.overrideAttrs (_: {
    src = pkgs.requireFile {
      name = "cider-linux-x64.AppImage";
      url = "https://cidercollective.itch.io/cider";
      sha256 = "6ee1ee9d4b45419d7860d1e7831dc7c2a9b94689f013a0bf483876c6b4d65062";
    };
  }))
]
```
then open cider-2

### Expected behaviour

Opening Cider normally

### Screenshots

_No response_

### Relevant log output

```console
[@ciderapp/izanami][AppleMusicAPI] Module loaded 
[@ciderapp/izanami][messages] Module loaded 
[@ciderapp/izanami][MarketplaceAPI] Module loaded 
[@ciderapp/izanami][Server] Server started {"port":10767}
IZANAMI_READY
[@ciderapp/genten] Loaded module: app-init
[74178:0503/183933.173790:WARNING:wayland_object.cc(179)] Binding to wl_seat version 8 but version 9 is availab
le.
[74178:0503/183933.173852:WARNING:wayland_object.cc(179)] Binding to zwp_pointer_gestures_v1 version 1 but vers
ion 3 is available.
[74178:0503/183933.173894:WARNING:wayland_object.cc(179)] Binding to zwp_linux_dmabuf_v1 version 3 but version 
5 is available.
[74178:0503/183933.323942:WARNING:wayland_surface.cc(200)] Server doesn't support zcr_alpha_compositing_v1.
[74178:0503/183933.323956:WARNING:wayland_surface.cc(215)] Server doesn't support overlay_prioritizer.
[74178:0503/183933.323958:WARNING:wayland_surface.cc(231)] Server doesn't support surface_augmenter.
[74178:0503/183933.323961:WARNING:wayland_surface.cc(265)] Server doesn't support zcr_color_management_surface.
[@ciderapp/genten] Loaded module: win-init
[@ciderapp/genten] Loaded module: win-http
[@ciderapp/genten] Loaded module: win-ipc
[@ciderapp/genten] Loaded module: steamdeck
[@ciderapp/genten] Loaded module: tray
[@ciderapp/genten] Loaded module: menubar
[@ciderapp/genten] Loaded module: mpris
[@ciderapp/genten] Loaded module: xdg
[74178:0503/183933.465550:ERROR:browser_main_loop.cc(278)] Gtk: gtk_widget_get_scale_factor: assertion 'GTK_IS_
WIDGET (widget)' failed
[@ciderapp/genten] Loaded module: win-events
[@ciderapp/genten] Error reading accent-color [ 'Requested setting not found' ]
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.23, NixOS, 25.05 (Warbler), 25.05.20250412.2631b0b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5ds20jm3x2s4z7wn3581r6lc9ybmh45b-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/403970
