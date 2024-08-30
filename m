From: "nezia1" <nezia1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bolt-launcher: init at 0.9.0
Date: Fri, 30 Aug 2024 20:42:39 +0000
Message-ID: <338470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338470
X-GitHub-Login: nezia1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

Trying to implement Bolt, a third-party Runescape launcher. However, I need help on it as I'm missing a few things and I would like to be reviewed. Closes  #296491

## Things done
Added the package, linked the correct libraries, added cmake files to libcef as well as pre/postInstall hooks. The application builds fine, however I cannot get it to run and I need input on this. When trying to run it, strace gives me:
```
openat(AT_FDCWD, "/nix/store/qavag7d0q4bslf85q61ika50h2prvk0y-cef-binary-121.3.13/lib/icudtl.dat", O_RDONLY) = -1 ENOENT (No such file or directory)
```

I suspect that there might be some path manipulation to do, as it looks for icudtl.dat in the wrong directory, even though it should be correctly installed?

- Built on platform(s)
  - [x] x86_64-linux

---
GitHub: https://github.com/NixOS/nixpkgs/pull/338470
base-commit: 2c327da4c5b6161de16ffb2fe9af74a93bb1fbaf
