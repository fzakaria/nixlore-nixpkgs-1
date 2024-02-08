From: "kennystrawnmusic" <kennystrawnmusic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: REGRESSION: Package request: nmap_graphical
Date: Thu, 08 Feb 2024 18:49:52 +0000
Message-ID: <287288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287288
X-GitHub-Login: kennystrawnmusic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

The `nmap_graphical` package (which installs `zenmap`, the official graphical frontend to `nmap`) was previously removed from nixpkgs due to it still depending on Python 2 back in 2020, however, Python 3 support has since been added as of 2024 and I've managed to get it working properly using `overrideAttrs` with the following changes to my `/etc/nixos/configuration.nix` file:

```
...
environment.systemPackages = with pkgs; [
  ...
  (nmap.overrideAttrs(old: rec {
    nativeBuildInputs = old.nativeBuildInputs ++ [
      gobject-introspection
      (python3.withPackages(pypkgs: [
        pypkgs.pygobject3
      ]))
      wrapGAppsHook
    ];

    buildInputs = old.buildInputs ++ [ gtk3 ];

    configureFlags = lib.remove "--without-zenmap" (lib.flatten old.configureFlags);

    installPhase = ''
      cd zenmap
      python setup.py install --prefix=$out
      sed -i "58a sys.path.append(\"$out/lib/python${python3.sourceVersion.major}.${python3.sourceVersion.minor}/site-packages/\")" $out/bin/zenmap
    '';
  }))
  ...
];
```
Although this hacky solution does work for getting Zenmap to work properly for those who are looking for a workaround to this issue, it would be helpful for other users who may not know what they're doing to either document this on a wiki page or, better yet, reintroduce the package that was removed while incorporating these overrides into the reintroduction.

**Metadata**

* homepage URL: https://nmap.org
* source URL: https://github.com/nmap/nmap
* license: npsl
* platforms: unix, linux, darwin, ...

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/287288
