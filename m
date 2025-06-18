From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `override` + `callPackages` behavior is inconsistent?
Date: Wed, 18 Jun 2025 15:36:48 +0000
Message-ID: <417893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417893
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`importNpmLock` is called with `callPackages`, and so is its `hooks` attribute. `importNpmLock`'s attrset also inherits from `hooks`. (This is a really bad explanation, see https://github.com/NixOS/nixpkgs/blob/dea90e26b0bb5f0014073ce9c5936d6d037f8cbc/pkgs/build-support/node/import-npm-lock/default.nix for the full context.)

Given this, the behavior I see here is a bit odd:
```nix
nix-repl> pkgs.importNpmLock.hooks.npmConfigHook.override.__functionArgs 
{
  callPackage = false;
  lib = false;
  makeSetupHook = false;
  nodejs = false;
  srcOnly = false;
}

nix-repl> pkgs.importNpmLock.npmConfigHook.override.__functionArgs       
{
  callPackages = false;
  fetchurl = false;
  lib = false;
  runCommand = false;
  stdenv = false;
}
```

Given `importNpmLock.npmConfigHook = importNpmLock.hooks.npmConfigHook`, why aren't their `override`s the same?

cc @infinisil @hsjobeki

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417893
