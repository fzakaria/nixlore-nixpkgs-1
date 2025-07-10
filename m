From: "NomAnor" <NomAnor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Qwt package is missing in Qt6
Date: Thu, 10 Jul 2025 08:05:33 +0000
Message-ID: <423981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423981
X-GitHub-Login: NomAnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Qwt package is missing from the Qt6 package list. As far as I can tell, the current package in the Qt5 list can be compiled with Qt6. Only the plugins need to be moved to the lib directory.

This it what I'm currently using as a workaround:
```nix
pkgs = nixpkgs.legacyPackages.x86_64-linux;
qwt = (pkgs.qt6.callPackage "${nixpkgs}/pkgs/development/libraries/qwt/default.nix" { }).overrideAttrs (prev: final: {
  preFixup = ''
    mkdir -p "$out/lib/qt-6/plugins"
    mv "$out/plugins/designer" "$out/lib/qt-6/plugins"
    rmdir "$out/plugins"
  '';
});
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/423981
