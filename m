From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renpy: disable steam
Date: Sat, 28 Mar 2026 04:12:20 +0000
Message-ID: <378251.c4146827132@nixpkgs.nixlore.dev>
In-Reply-To: <378251@nixpkgs.nixlore.dev>
References: <378251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378251#issuecomment-4146827132
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is the correct patch to add.

Ren'Py games should be able to use the Steamworks API even if it is not launched using the Steam client. It is even necessary in some scenarios, such as developing a Ren'Py game to be released on Steam on my local machine with NixOS.

> I don't think Ren'Py Steam support can work with Nixpkgs Steam so there's no harm IMO.

Actually games not launched with Steam can use Steamworks API to talk to the running instance of Steam packaged in nixpkgs. I have got it working in #497714, and there are other examples existing in nixpkgs as you can find by searching `libsteam_api` and `steamworks`.

I think the real issue is that either I or the upstream is mistaken about where `steam_appid.txt` should be put. According to the official Steamworks API [documentation](https://partner.steamgames.com/doc/sdk/api), it should be put in the working directory instead of next to `sys.executable` (although they seem to have been assumed to be the same directory for typical usage of Ren'Py).

If we want to disable Steam-related functionalities for a game, we need to patch the game instead of Ren'Py. KSRE (the game in question that leads to this PR) does this for their [workflow](https://codeberg.org/fhs/katawa-shoujo-re-engineered/src/tag/v2.0.4/.woodpecker/flatpak.yml#L56-L57) of building the Flatpak package:

```yaml
      # Disable Steam Achievements for Flatpak release since they're no-op outside of Steam.
      - sed -i 's/define config.steam_appid = "3068300"/define config.steam_appid = None/g' game/achievement.rpy
```

I am currently working on upgrading Ren'Py (#504002) as well as packaging Steamworks API (#502080). I think I will do some investigation to see whether I can revert the patch in this PR. Please subscribe notifications of the two linked PRs and/or review them if you are interested.
