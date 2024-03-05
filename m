From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix longstanding bug in lua envHook causing relative module imports to stop working
Date: Tue, 05 Mar 2024 09:05:48 +0000
Message-ID: <289135.c1978270396@nixpkgs.nixlore.dev>
In-Reply-To: <289135@nixpkgs.nixlore.dev>
References: <289135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289135#issuecomment-1978270396
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I now verified that this particular merge broke some lua* stuff (just reverting it fixes the builds), but I haven't investigated deeper.  Examples:
- [`linuxPackages.bcc`](https://hydra.nixos.org/build/251806318)
  ```
  /nix/store/8xaaf8ya90arb768ghd2ln0ad41zys5n-luajit-2.1.1693350652/bin/luajit: unknown luaJIT command or jit.* modules not installed
  ```
- [`knot-resolver`](https://hydra.nixos.org/build/251929558)
  ```
  tests/meson.build:27:4: ERROR: Problem encountered: missing luajit package: cqueues
  ```
- `luaPackages.sqlite` and various `vimPlugins.*` affected by
  https://hydra.nixos.org/build/251939883
  but there's probably also some other issue in that case, as just reverting this PR doesn't fix it
- [`awesome`](https://hydra.nixos.org/build/252297974/nixlog/2/tail)
- [`libpeas2`](https://hydra.nixos.org/build/251988017/nixlog/3/tail)
  
/cc the corresponding staging-next PR #292500
