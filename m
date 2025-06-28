From: "jjramsey" <jjramsey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Workrave: Installed GNOME extension does not work with current GNOME shell
Date: Sat, 28 Jun 2025 01:39:37 +0000
Message-ID: <420671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420671
X-GitHub-Login: jjramsey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Describe the bug

Workrave isn't built with the `configure` option `--enable-gnome45` (which actually applies to shells later than GNOME 45 as well) [ETA: and also not built with GTK4 support either, see [here](https://groups.google.com/g/linux.debian.bugs.dist/c/upKgOylvhUA)], and thus the GNOME extension installed when the Workrave package is installed is the wrong one and doesn't work.

[ETA: The GNOME extension is also not suitably patched following the , and ~~`XDG_DATA_DIRS` doesn't include the location of Workrave's gsettings schemas~~ Workrave's C++ applet sources--which aren't affected by `wrapGAppsHook3--aren't patched to use hardcoded paths to the nix store,  as in [these examples](https://github.com/NixOS/nixpkgs/tree/4d93befa4724e75676d64abbaabfd6d5b6ae75e3/pkgs/test/make-hardcode-gsettings-patch/fixtures). All off these things are needed for the GNOME extension to work.]

### Steps to reproduce

1. Add `workrave` to the `environment.systemPackages` list in `configuration.nix` and run `sudo nixos-rebuild switch --upgrade`.
2. Start GNOME.
3. Click on the upper left corner in GNOME 48 and start typing the word "Extensions" to bring up an icon for the GNOME Extensions manager.



### Expected behaviour

Workrave extension shown in extension manager shouldn't be greyed out.

### Screenshots

![Image](https://github.com/user-attachments/assets/22675c18-de92-47ba-b26c-b102947600bf)

### Relevant log output

```console

```

### Additional context

I started off with this overlay:
```nix
nixpkgs.overlays = [
    (final: prev: {
      workrave = prev.workrave.overrideAttrs (
        finalAttrs: prevAttrs: {
          configureFlags = # prevAttrs.configureFlags ++
            [ "--enable-gnome45" ];
          buildInputs = prevAttrs.buildInputs ++ [ pkgs.gtk4 ];
        }
      );
    })
  ];
```
However, on its own, it was not enough.

I managed to get a crudely hacked version of the extension to kind of work in a nested GNOME Wayland instance. In my version of the extension, `import Workrave from "gi://Workrave?version=2.0";` is replaced with
```js
import GIRepository from 'gi://GIRepository';
GIRepository.Repository.prepend_search_path('/nix/store/j4aw5jqby0vwyinjayjidxldlqs0v7q9-workrave-1.10.53/lib/girepository-1.0');
const Workrave = (await import("gi://Workrave?version=2.0")).default;
```
following the example described in https://nixos.org/manual/nixpkgs/stable/#ssec-gnome-common-issues-unwrappable-package.

The nested GNOME Wayland instance was launched as
```sh
XDG_DATA_DIRS="/nix/store/j4aw5jqby0vwyinjayjidxldlqs0v7q9-workrave-1.10.53/share/gsettings-schemas/workrave-1.10.53:$XDG_DATA_DIRS" dbus-run-session -- gnome-shell --nested --wayland
```
Then the hacked extension was enabled with `gnome-extensions enable workrave2-hack@workrave.org`. Note that once testing is done, one should run `gnome-extensions disable workrave2-hack@workrave.org` to avoid problems.

If `XDG_DATA_DIRS` is not modified, the extension will not work. I found that out the hard way.

Obviously, this approach is a crude and *very* fragile hack, but it should give an idea of how to modify the Nix package properly.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.34, NixOS, 25.05 (Warbler), 25.05.804936.a676066377a2`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - channels(root): `"nixos-25.05"`
 - nixpkgs: `/nix/store/zlc6g9gnww4c7ab6pyl16abql29wi3df-nixos-25.05/nixos`


### Notify maintainers

@prikhi 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/420671
