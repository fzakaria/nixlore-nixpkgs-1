From: "thyTwilightGoth" <thyTwilightGoth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa 24.0.7 Breaks FFXIV running via XIVLauncher on Intel Arc GPU's
Date: Tue, 11 Jun 2024 22:13:06 +0000
Message-ID: <318914.c2161690414@nixpkgs.nixlore.dev>
In-Reply-To: <318914@nixpkgs.nixlore.dev>
References: <318914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/318914#issuecomment-2161690414
X-GitHub-Login: thyTwilightGoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My bad, I assumed it was a Mesa Error and did not check my dmesg log:
```
[ 2038.106646] Fence expiration time out i915-0000:03:00.0:ffxiv_dx11.exe[6768]:1ccbe0!
[ 2039.179855] i915 0000:03:00.0: [drm] GPU HANG: ecode 12:1:84dfd7f7, in ffxiv_dx11.exe [6768]
[ 2039.179864] i915 0000:03:00.0: [drm] ffxiv_dx11.exe[6768] context reset due to GPU hang
```

I originally made this post hoping for a temp solution to run the game with a older Mesa version, however the error is in the DRM driver which I am pretty sure no temp solutions could be found for it. On the bright side, setting the game to below 1080p makes the game run and not crash. @Alanazane ty for bring that to my attention I was losing my sanity trying to find the bug.
