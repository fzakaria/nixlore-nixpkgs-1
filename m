From: "Juul-Mc-Goa" <Juul-Mc-Goa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zotero: fails to launch on x86_64-linux
Date: Sat, 15 Mar 2025 00:24:49 +0000
Message-ID: <389978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389978
X-GitHub-Login: Juul-Mc-Goa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Launching zotero from the terminal results in:
```
error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```
It seems that [this line](https://github.com/NixOS/nixpkgs/blob/708bb03fb173634aebc79ece93b818f00fa005d9/pkgs/by-name/zo/zotero/linux.nix#L62) adds a non-existing location `${stdenv.cc.cc.lib}/lib64` to rpath.

The following quick fix (simply replacing `lib64` by `lib`) seems to work:
```nix
      (zotero.overrideAttrs (final: previous: {
        libPath =
          lib.makeLibraryPath [
            alsa-lib
            atk
            cairo
            dbus-glib
            gdk-pixbuf
            glib
            gtk3
            libGL
            libva
            xorg.libX11
            xorg.libXcomposite
            xorg.libXcursor
            xorg.libXdamage
            xorg.libXext
            xorg.libXfixes
            xorg.libXi
            xorg.libXrandr
            xorg.libXtst
            xorg.libxcb
            libgbm
            pango
            pciutils
          ]
          + ":"
          + lib.makeSearchPathOutput "lib" "lib" [ stdenv.cc.cc ];
          postFixup = ''
            for executable in \
              zotero-bin plugin-container updater vaapitest \
              minidump-analyzer glxtest
            do
              if [ -e "$out/usr/lib/zotero-bin-${final.version}/$executable" ]; then
                patchelf --interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" \
                  "$out/usr/lib/zotero-bin-${final.version}/$executable"
              fi
            done
            find . -executable -type f -exec \
              patchelf --set-rpath "$libPath" \
                "$out/usr/lib/zotero-bin-${final.version}/{}" \;
          '';
      }))
```

### Steps to reproduce

```bash
$ nix-shell -p 'zotero'
$ zotero
```

### Expected behaviour

The application starts successfully

### Screenshots

_No response_

### Relevant log output

```console
/nix/store/cammdp64qaybwp2r52ff4hll91g009xw-zotero-7.0.11/usr/lib/zotero-bin-7.0.11/zotero-bin: error while loading shared libraries: libstdc++.so.6: cannot open shared object file: No such file or directory
```

### Additional context

_No response_

### System metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.6, NixOS, 25.05 (Warbler), 25.05.20250313.6607cf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - channels(root): `""`
 - nixpkgs: `/nix/store/sznkl4iwqvxprlg05fx24xx8bd8j7y6l-source`
```

### Notify maintainers

@AtilaSaraiva
@justanotherariel 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389978
