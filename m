From: "Scrumplex" <Scrumplex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] mpc: 0.34 -> 0.35
Date: Fri, 01 Nov 2024 09:04:48 +0000
Message-ID: <347387.rc1825608326@nixpkgs.nixlore.dev>
In-Reply-To: <347387.patch.77ec23d6aff5@nixpkgs.nixlore.dev>
References: <347387@nixpkgs.nixlore.dev> <347387.patch.77ec23d6aff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347387#discussion_r1825608326
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/mpd.nix b/nixos/tests/mpd.nix
> @@ -1,12 +1,13 @@
> [...]
>        # Sourced from http://freemusicarchive.org/music/Blue_Wave_Theory/Surf_Music_Month_Challenge/Skyhawk_Beach_fade_in
> -      # License: http://creativecommons.org/licenses/by-sa/4.0/
>  
>        name = "Blue_Wave_Theory-Skyhawk_Beach.mp3";
>        url = "https://freemusicarchive.org/file/music/ccCommunity/Blue_Wave_Theory/Surf_Music_Month_Challenge/Blue_Wave_Theory_-_04_-_Skyhawk_Beach.mp3";
> -      sha256 = "0xw417bxkx4gqqy139bb21yldi37xx8xjfxrwaqa0gyw19dl6mgp";
> +      hash = "sha256-91VDWwrcP6Cw4rk72VHvZ8RGfRBrpRE8xo/02dcJhHc=";
> +      meta.license = lib.licenses.cc-by-nc-sa-40;

http://freemusicarchive.org/music/Blue_Wave_Theory/Surf_Music_Month_Challenge/Skyhawk_Beach_fade_in specifies that the license is CC BY SA 4.0. Setting this to CC BY NC SA 4.0 makes the test closure unfree

```suggestion
      meta.license = lib.licenses.cc-by-sa-40;
```
