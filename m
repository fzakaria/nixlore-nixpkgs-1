From: "Ruin0x11" <Ruin0x11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libretro: add EasyRPG core
Date: Mon, 19 Feb 2024 17:51:54 +0000
Message-ID: <289443.rc1494890378@nixpkgs.nixlore.dev>
In-Reply-To: <289443.rc1494794406@nixpkgs.nixlore.dev>
References: <289443@nixpkgs.nixlore.dev> <289443.rc1494794406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289443#discussion_r1494890378
X-GitHub-Login: Ruin0x11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/retroarch/update_cores.py b/pkgs/applications/emulators/retroarch/update_cores.py
> @@ -50,6 +50,7 @@
>      "dolphin": {"repo": "dolphin"},
>      "dosbox": {"repo": "dosbox-libretro"},
>      "dosbox-pure": {"repo": "dosbox-pure", "owner": "schellingb"},
> +    "easyrpg": {"repo": "Player", "owner": "EasyRPG", "fetch_submodules": True, "rev": "0.8"},

From what I understand, the standalone `easyrpg-player` in `nixpkgs` is pinned to `0.8` because of an incompatibility with the `fmt` lib. Because of this, one of its dependencies (`liblcf`) has not been updated either, so when building with the latest commit this error occurs:

```
error: builder for '/nix/store/ys55r8krbnnncwwsg2gvzsshwdyir4wz-libretro-easyrpg-unstable-2024-01-28.drv' failed with exit code 2;
       last 10 log lines:
       >    52 |         return HasRpg2k3BattleSystem() && lcf::Data::battlecommands.easyrpg_fixed_actor_facing_direction > 0;
       >       |                                                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > /build/source/src/feature.cpp: In function 'bool Feature::HasFixedEnemyFacingDirection()':
       > /build/source/src/feature.cpp:56:69: error: 'class lcf::rpg::BattleCommands' has no member named 'easyrpg_fixed_enemy_facing_direction'
       >    56 |         return HasRpg2k3BattleSystem() && lcf::Data::battlecommands.easyrpg_fixed_enemy_facing_direction > 0;
       >       |                                                                     ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > make[2]: *** [CMakeFiles/EasyRPG_Player.dir/build.make:594: CMakeFiles/EasyRPG_Player.dir/src/feature.cpp.o] Error 1
       > make[2]: *** Waiting for unfinished jobs....
       > make[1]: *** [CMakeFiles/Makefile2:105: CMakeFiles/EasyRPG_Player.dir/all] Error 2
       > make: *** [Makefile:136: all] Error 2
```

`liblcf` seems to be used only by the standalone `easyrpg-player` so far. So, in order to maintain parity with the `nixpkgs` version, I replicated the version pinning and patchset here:

https://github.com/NixOS/nixpkgs/blob/5199001f7c631353399098ffd59a07bcaa77f3b9/pkgs/games/easyrpg-player/default.nix#L42-L59

I think patching `easyrpg-player` and `liblcf` could be a separate change.
