From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Documentation: DocBook XML tags in option descriptions
Date: Mon, 25 Nov 2024 23:47:46 +0000
Message-ID: <359157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/359157
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Problem

We still have remnants of DocBook XML in NixOS module description strings. They contain things such as `<filename>` or `<literal>`. This isn't valid HTML but is tolerated by browsers, apparently. E.g. search.nixos.org simply renders it verbatim, while nixos-render-docs escapes it in the HTML output, which then makes the tags visible.

This surfaced in [NGIpkgs](https://github.com/ngi-nix/ngipkgs/) where @lorenzleutgeb ran the NixOS module documentation output through the `vnu` validator.

`rg '<filename'</pre>`
```
nixos/doc/manual/configuration/x-windows.chapter.md
330:The function `pkgs.writeText <filename> <content>` can be useful if you

nixos/modules/services/web-apps/monica.nix
260:        <filename>.env</filename> file.
269:        this: in the resulting <filename>.env</filename> file, the
271:        contents of the <filename>/run/keys/oidc_secret</filename>

nixos/modules/services/web-apps/agorakit.nix
270:        <filename>.env</filename> file.
279:        this: in the resulting <filename>.env</filename> file, the
281:        contents of the <filename>/run/keys/oidc_secret</filename>

nixos/modules/services/hardware/keyd.nix
58:      ''Use keyboards.<filename>.ids instead. If you don't need a multi-file configuration, just add keyboards.default before the ids. See https://github.com/NixOS/nixpkgs/pull/243271.'')
60:      ''Use keyboards.<filename>.settings instead. If you don't need a multi-file configuration, just add keyboards.default before the settings. See https://github.com/NixOS/nixpkgs/pull/243271.'')

nixos/modules/services/hardware/display.nix
27:        parameter as `edid/<filename>`.
126:              An EDID filename to be used for configured display, as in `edid/<filename>`.

nixos/modules/services/networking/onedrive.xml
14:  To enable OneDrive support, add the following to your <filename>configuration.nix</filename>:
18:  This installs the <literal>onedrive</literal> package and a service <literal>onedriveLauncher</literal> which will instantiate a <literal>onedrive</literal> service for all your OneDrive accounts. Follow the steps in documentation of the onedrive client to setup your accounts. To use the service with multiple accounts, create a file named <filename>onedrive-launcher</filename> in <filename>~/.config</filename> and add the filename of the config directory, relative to <filename>~/.config</filename>. For example, if you have two OneDrive accounts with configs in <filename>~/.config/onedrive_bob_work</filename> and <filename>~/.config/onedrive_bob_personal</filename>, add the following lines:
25:  No such file needs to be created if you are using only a single OneDrive account with config in the default location <filename>~/.config/onedrive</filename>, in the absence of <filename>~/.config/onedrive-launcher</filename>, only a single service is instantiated, with default config path.

nixos/modules/services/networking/wvdial.nix
22:          <filename>/etc/wvdial.conf</filename>.

nixos/modules/services/networking/ircd-hybrid/ircd.conf
21: *        .include <filename>

nixos/modules/services/networking/jigasi.nix
102:        Contents of the <filename>sip-communicator.properties</filename> configuration file for jigasi.

nixos/modules/services/x11/desktop-managers/budgie.nix
24:          <filename>${nixos-background-light.gnomeFilePath}</filename>
32:          <filename>${nixos-background-dark.gnomeFilePath}</filename>

nixos/modules/services/x11/desktop-managers/gnome.nix
41:          <filename>${nixos-background-light.gnomeFilePath}</filename>
42:          <filename-dark>${nixos-background-dark.gnomeFilePath}</filename-dark>

pkgs/tools/system/cm-rgb/default.nix
52:      in <filename>configuration.nix</filename>.

pkgs/data/misc/nixos-artwork/wallpapers.nix
31:    <filename>${src}</filename>

pkgs/os-specific/linux/systemd/0007-Change-usr-share-zoneinfo-to-etc-zoneinfo.patch
23:-    <para><filename>/etc/localtime</filename> -&gt; <filename>../usr/share/zoneinfo/…</filename></para>
24:+    <para><filename>/etc/localtime</filename> -&gt; <filename>zoneinfo/…</filename></para>
32:-    <filename>/usr/share/zoneinfo/</filename>, followed by a timezone
33:+    <filename>/etc/zoneinfo/</filename>, followed by a timezone

pkgs/by-name/aw/aws_mturk_clt/package.nix
39:        <filename>mturk.properties<filename> in the current directory,
```
## Proposal

Replace those strings with sensible markup. We currently don't have any, but it's definitely worth having. Worst case we'd just have markdown backticks, which denotes "code objects" and is a rather crude approximation -- but better than nothing.

## Checklist

- [x] checked [latest Nixpkgs manual] \([source][nixpkgs-source]) and [latest NixOS manual] \([source][nixos-source])
- [x] checked [open documentation issues] for possible duplicates
- [x] checked [open documentation pull requests] for possible solutions

---

Note for maintainers: Please tag this issue in your PR.

@hsjobeki @GetPsyched

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc
[latest Nixpkgs manual]: https://nixos.org/manual/nixpkgs/unstable/
[latest NixOS manual]: https://nixos.org/manual/nixos/unstable/
[nixpkgs-source]: https://github.com/NixOS/nixpkgs/tree/master/doc
[nixos-source]: https://github.com/NixOS/nixpkgs/tree/master/nixos/doc/manual
[open documentation issues]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+documentation%22
[open documentation pull requests]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+documentation%22%2C%226.topic%3A+documentation%22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/359157
