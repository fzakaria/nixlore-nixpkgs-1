From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zelda64recomp: init at 1.2.2
Date: Tue, 24 Jun 2025 17:58:48 +0000
Message-ID: <313013.c3001405244@nixpkgs.nixlore.dev>
In-Reply-To: <313013@nixpkgs.nixlore.dev>
References: <313013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313013#issuecomment-3001405244
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After these latest pushes, the game still compiles, however it immediately crashes when run.

```
✔ >>  Zelda64Recompiled 
Failed to preload executable!
SDL Video Driver: wayland
Opening mod mm_recomp_camera_fixes
Opening mod mm_recomp_fancy_jumps
Opening mod mm_seam_fix
Opening mod MM_EZ_Text_Replacer_API
Opening mod mm_recomp_map_overhaul
Opening mod play_as_cj
Opening mod this_band_sucks
Opening mod mm_recomp_draw_distance
Opening mod mm_recomp_textured_stars
Opening mod mm_MMN64HD
Opening mod ProxyMM_ObjDepLoader
Opening mod mm_recomp_better_double_sot
Opening mod mm_recomp_message_hooks
Opening mod mm_recomp_song_utils
Opening mod mm_bigger_wallets
Opening mod ProxyMM_3DItems
fish: Job 1, 'Zelda64Recompiled' terminated by signal SIGSEGV (Address boundary error)
```

(I'd remove the mods if I could find where it sticks them, but from what I've read the mods aren't actually loaded until after the main menu, so they shouldn't be the cause of the issue - And they worked before.)

Edit: Verified on my Laptop:
```
Failed to preload executable!
SDL Video Driver: wayland
fish: Job 1, 'Zelda64Recompiled' terminated by signal SIGSEGV (Address boundary error)
```
