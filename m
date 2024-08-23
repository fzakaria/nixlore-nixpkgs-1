From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mesonEmulatorHook:_don=E2=80=99t_use_`lib.escap?= =?utf-8?q?eShellArg`?=
Date: Fri, 23 Aug 2024 23:32:21 +0000
Message-ID: <336890.c2307924404@nixpkgs.nixlore.dev>
In-Reply-To: <336890@nixpkgs.nixlore.dev>
References: <336890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336890#issuecomment-2307924404
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if there happens to be a naughty ' within the emulator command? Which is actually the case for dummy emulator (when `stdenv.buildPlatform.canExecute stdenv.hostPlatform`.
```
nix-repl> stdenv.hostPlatform.emulator pkgs
"/nix/store/4bj2kxdm1462fzcc2i2s4dn33g2angcc-bash-5.2p32/bin/bash -c '\"$@\"' --"
```
