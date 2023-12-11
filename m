From: "suntropez" <suntropez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `pkgsStatic.php82` seems to evaluate forever
Date: Mon, 11 Dec 2023 16:04:59 +0000
Message-ID: <273586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/273586
X-GitHub-Login: suntropez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Entering `pkgsStatic.php82` leads to a long evaluation that ends up getting killed in my host due to memory usage. Both `pkgsMusl.php82` and regular `php82` seem fine.

### Steps To Reproduce
```
nix repl --expr 'import <nixpkgs> {}'

pkgsStatic.php82
```
### Expected behavior
Getting a derivation back as usual.

### Additional context
Running with `--print-function-calls` or something like that got me believing it's something to do with the package's `composeOverrides`.

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.4-200.fc39.x86_64, Fedora Linux, 39 (KDE Plasma), nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - channels(user): `"nixpkgs"`
 - nixpkgs: `/home/<user>/.nix-defexpr/channels/nixpkgs`
 - ^ = https://nixos.org/channels/nixpkgs-unstable as of 2023-12-11
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/273586
