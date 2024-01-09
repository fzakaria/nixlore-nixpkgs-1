From: "witchof0x20" <witchof0x20@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam, xivlauncher: Time in game for FFXIV (XIVLauncher) and FFXI (steam) is incorrectly reported
Date: Tue, 09 Jan 2024 22:06:32 +0000
Message-ID: <279893.c1883875778@nixpkgs.nixlore.dev>
In-Reply-To: <279893@nixpkgs.nixlore.dev>
References: <279893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279893#issuecomment-1883875778
X-GitHub-Login: witchof0x20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like windows (MSVC) and Linux have different conceptions of the TZ environment variable (America/New_York vs EST5EDT), and FFXIV (which surely inherited code from FFXI) acts differently when the TZ environment value is present, but expects its value in windows format (https://learn.microsoft.com/en-us/cpp/c-runtime-library/reference/tzset?view=msvc-170)

`TZ=EST5EDT XIVLauncher` also causes the game's time to work correctly (for me)
```nix
(channels.unstable.xivlauncher.override {
      steam = (channels.unstable.steam.override {
        extraProfile = ''
          unset TZ
        '';
      });
```

also displays time correctly.  So it seems like https://github.com/NixOS/nixpkgs/pull/44602 causes issues for FFXIV by setting TZ
