From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pd-plugins/Gem no longer works
Date: Sun, 15 Oct 2023 14:32:52 +0000
Message-ID: <261228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/261228
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Since #230569 the puredata Gem plugin no longer works.

### Steps To Reproduce

Shell.nix:
```
{ pkgs ? import <nixpkgs> {} }:

pkgs.mkShell {
  buildInputs = [
    (pkgs.puredata-with-plugins [ pkgs.gem pkgs.cyclone ])
  ];
}
```
Then: pd -lib Gem

### Expected behavior

Successfully load the Gem plugin and

### Additional context

Apparently pd became more picky about the directories in the `-path`. With the following change:
```
  postInstall = ''
    mv "$out/lib/pd/extra/Gem" "$out/"
    rm -rf $out/lib
  '';
```
... the Gem plugin can now be loaded (the warnings about NDI are just warnings), but using Gem now segfaults.

### Notify maintainers

@carlthome

---
GitHub: https://github.com/NixOS/nixpkgs/issues/261228
