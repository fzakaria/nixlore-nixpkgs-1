From: "httpdev" <httpdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: davinci-resolve-studio: Hardware color panels don't work
Date: Thu, 19 Dec 2024 00:49:18 +0000
Message-ID: <366384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366384
X-GitHub-Login: httpdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Davinci Resolve Studio (and probably also the davinci-resolve package, which uses the same source) does not find a DaVinci Resolve Micro Panel attached via USB. Debugging this led to the following:

- The `resolve` binary loads `libs/libDaVinciPanels.so`
- `libDaVinciPanels.so` unsuccessfully tries to dynamically load `/usr/lib64/libDaVinciPanelAPI.so`. This is done in a `dlopen()` call with the absolute path in a hardcoded string and confirmed by `strace`.
- `libDaVinciPanels.so` comes hidden in `share/panels/dvpanel-framework-linux-x86_64.tgz`

The solution is to unpack the `share/panels/dvpanel-framework-linux-x86_64.tgz` to `$out/lib`, which will get mapped to `/usr/lib64` by `buildFHSEnv`. With this modification, the panel is found under NixOS 24.11 and Resolve Studio 19.1.

Solution (I haven't figured out how to do a pull request, sorry):

Modify
```
        mkdir -p $out 
        test -e ${lib.escapeShellArg appimageName}
        appimage-run ${lib.escapeShellArg appimageName} -i -y -n -C $out
```
by adding two lines at the end:
```
        mkdir -p $out 
        test -e ${lib.escapeShellArg appimageName}
        appimage-run ${lib.escapeShellArg appimageName} -i -y -n -C $out
        mkdir -p $out/lib
        tar xvf $out/share/panels/dvpanel-framework-linux-x86_64.tgz -C $out/lib
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Attach Davinci Resolve Micro Panel via USB.
1. `nix build nixkpgs#davinci-resolve-studio`
1. `result/bin/davinci-resolve-studio`
1. Open any project and go to the color page.
1. Use the wheels on the panel. The values on the color page (lift, saturation etc.) do not change.

## Expected behavior

The values on the color page should change.

## Screenshots

## Additional context

## Metadata

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.
@amarshall
@jshcmpbll
@orivej

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366384
