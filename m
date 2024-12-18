From: "sebaszv" <sebaszv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tidal-hifi: Launch wrapper flags split
Date: Wed, 18 Dec 2024 23:46:25 +0000
Message-ID: <366368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366368
X-GitHub-Login: sebaszv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

This package wraps the binary to add chromium flags for Wayland support if `NIXOS_OZONE_WL` is set. This is standard, respected practice for chromium packages.

[package wrapper](https://github.com/NixOS/nixpkgs/blob/nixos-24.11/pkgs/by-name/ti/tidal-hifi/package.nix#L109):
```nix
  postFixup = ''
    makeWrapper $out/opt/tidal-hifi/tidal-hifi $out/bin/tidal-hifi \
      --prefix LD_LIBRARY_PATH : "${lib.makeLibraryPath finalAttrs.buildInputs}" \
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
      "''${gappsWrapperArgs[@]}"
    substituteInPlace $out/share/applications/tidal-hifi.desktop \
      --replace "/opt/tidal-hifi/tidal-hifi" "tidal-hifi"
  '';
```

This should work as expected like with other chromium apps, like Brave Browser.\
I mention it as an example since it is correctly wrapped and does have Brave open\
under Wayland with `NIXOS_OZONE_WL` set. This works. Inspecting the process\
command lines, all seems good in line with the observed behaviour.

`tidal-hifi` does not however. It launches under X11, rather than Wayland as it is meant\
to by the wrapper since `NIXOS_OZONE_WL` is set.

I eventually saw that the main process command line, which is the wrapped one, is not\
interpreted correctly. I've observed something like the following:\
`/nix/store/v7alh9f4i87bqi99n9397z0lq1zsx563-tidal-hifi-5.17.0/opt/tidal-hifi/tidal-hifi --enable-features=WaylandWindowDecorations}} ${NIXOS_OZONE_WL:+${WAYLAND_DISPLAY:+--ozone-platform-hint=auto`.

The flags are split into:
- `--enable-features=WaylandWindowDecorations}}`
- `${NIXOS_OZONE_WL:+${WAYLAND_DISPLAY:+--ozone-platform-hint=auto`

These are supposed to be joined as `${NIXOS_OZONE_WL:+${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}` and should have been expanded and interpolated into the final command line as including or excluding the flags.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Launch `tidal-hifi`.
2. Inspect the command line executed for the main `tidal-hifi` process to view its flags.
    Example: `ps aux | grep tidal-hifi | grep ozone-platform`

## Expected behavior

The wrapped process command line should expand the default values correctly, rather than split them.\
The final command line should cleanly either have included or excluded the additional flags altogether.

## Screenshots

![imagen](https://github.com/user-attachments/assets/85167dec-b251-4928-95ac-91fcf3c2e6dd)

## Additional context

I tried changing the derivation to add the flags in various forms, but the end result was always the same.\
The wrapper flags don't seem to be used or interpreted correctly. The issue is going over my head.

I am happy to try to fix it myself, but I am still rather new to the Nix/nixpkgs ecosystem, so how the wrapping\
and such works at this stage is a bit beyond me.\
So I figured I'd open an issue to get some direction about where the issue may lie, if it isn't taken care of already.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 24.11 (Vicuna), 24.11.20241216.3945713`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/wj2qla569hnxwqfc26imv5hqbxc1rc27-source`


## Notify maintainers

@qbit
@spikespaz

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366368
