From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] cc-wrapper: add support for `shadowstack` hardening flag
Date: Sat, 13 Jul 2024 17:03:14 +0000
Message-ID: <326819.c2226997453@nixpkgs.nixlore.dev>
In-Reply-To: <326819@nixpkgs.nixlore.dev>
References: <326819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326819#issuecomment-2226997453
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow the patch does not get applied:
```
nix-repl> pkgsExtraHardening.glibc.patches
[
  …/pkgs/development/libraries/glibc/2.39-master.patch
  …/pkgs/development/libraries/glibc/nix-locale-archive.patch
  …/pkgs/development/libraries/glibc/dont-use-system-ld-so-cache.patch
  …/pkgs/development/libraries/glibc/dont-use-system-ld-so-preload.patch
  …/pkgs/development/libraries/glibc/fix_path_attribute_in_getconf.patch
  …/pkgs/development/libraries/glibc/fix-x64-abi.patch
  …/pkgs/development/libraries/glibc/nix-nss-open-files.patch
  …/pkgs/development/libraries/glibc/0001-Revert-Remove-all-usage-of-BASH-or-BASH-in-installed.patch
  …/pkgs/development/libraries/glibc/reenable_DT_HASH.patch
]
```

But the correct flag is applied:
```
nix-repl> pkgsExtraHardening.glibc.override (old: builtins.trace old.enableCETRuntimeDefault old)
trace: true
«derivation /nix/store/y3d837gcqkqa685018y809wgxh832i3k-glibc-2.39-52.drv»
```
