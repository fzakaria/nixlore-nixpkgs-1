From: "Atry" <Atry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/builders/packages/opengl: clarify that `LD_LIBRARY_PATH` should not include `libglvnd`
Date: Fri, 19 Jul 2024 19:39:53 +0000
Message-ID: <328498.c2240004482@nixpkgs.nixlore.dev>
In-Reply-To: <328498@nixpkgs.nixlore.dev>
References: <328498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328498#issuecomment-2240004482
X-GitHub-Login: Atry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are existing nix binaries linked with `libglvnd`. Is it the best practice?

https://github.com/NixOS/nixpkgs/blob/fdcd8bd1120f18e2e925797c0724668bd1e14388/pkgs/games/pinball/default.nix#L19

```
$ objdump -x "$(nix build --print-out-paths nixpkgs#pinball)"/bin/pinball | grep RUNPATH
```
```
  RUNPATH              /nix/store/2jpf21sn4ii7hn6gxgmynvw4a1a7nyzl-SDL-1.2.15/lib:/nix/store/252hll9g2cnl8zz3fcx31vncg76x09f6-libSM-1.2.4/lib:/nix/store/nwac700khgqdlf7xbfygncdhqdga0ksw-libICE-1.1.1/lib:/nix/store/6apnvqjrvnx5cy49c8730ylgpxziysmk-libglvnd-1.7.0/lib:/nix/store/71f51wna6hicaqnn0kwgkqm9wz3w6fyk-SDL_image-1.2.12/lib:/nix/store/kv27m0jpjvgjqn7lbf4k7hjz7q6rnv9v-SDL_mixer-1.2.12/lib:/nix/store/hzijc37r1vb73q20anjv0qxchawplk5n-glu-9.0.3/lib:/nix/store/35pq4hr29c3sl79lgfwgsvd9nwzyp4am-glibc-2.39-5/lib:/nix/store/f1ii69v7p27z1r5zybmlbld3bdzm6a5f-gcc-13.2.0-lib/lib
```
