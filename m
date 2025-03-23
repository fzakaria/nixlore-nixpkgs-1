From: "HouseDwarfSpace" <HouseDwarfSpace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankama-launcher: init at 3.12.24
Date: Sun, 23 Mar 2025 17:04:17 +0000
Message-ID: <337438.c2746314480@nixpkgs.nixlore.dev>
In-Reply-To: <337438@nixpkgs.nixlore.dev>
References: <337438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337438#issuecomment-2746314480
X-GitHub-Login: HouseDwarfSpace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I encountered the same issue, for some reason you need to set the APPIMAGE env variable when launching the launcher for the first time, it works fine after that
> 
> I'm having the same issue. What do you set the env variable as? As a test, when I put any location at the end of this command, it lets me load the launcher, but then it doesn't let me download Dofus.
> 
> ```
> export APPIMAGE=
> ```

I am also experiencing the same issue. After `export APPIMAGE=1`, the launcher manages to start and I can login and choose which game to download. But the download never actually happens - if I click on the download Details I get an indefinite _Connecting with the Krosmoz_ message. I'm not using any fancy DNS settings - this is the only snippet of nix code that takes care of networking for me:

```
networking = {
    hostName = "nixos";
    networkmanager.enable = true;
}
```

From the logs that `ankama-launcher` spits to stdout, I see:

```
23/03/2025, 18:01:29.875 - info: [KPI] gameUpdate 
{
  type: 'UPGRADE',
  funnelStep: 'HIT',
  gameUid: 'dofus',
  releaseName: 'dofus3',
  autoUpgrade: true,
  sourceVersion: false,
  targetVersion: undefined,
  reason: 'repair_hit',
  downloadSpeed: undefined,
  updateSize: undefined,
  updateFiles: undefined
}
23/03/2025, 18:01:29.876 - debug: [KPI] event 677 added
23/03/2025, 18:01:29.876 - info: [RELEASE_UPDATE] createUpdate dofus dofus3
23/03/2025, 18:01:30.322 - warn: [ZB-514] setConfiguration (load)
23/03/2025, 18:01:30.332 - debug: [RELEASE HOOK] hook not defined in configuration, skipping 
{ release: 'dofus3', gameUid: 'dofus', hook: 'settings_changed' }
23/03/2025, 18:01:30.340 - debug: [GAME_CONFIG] New configuration dofus dofus3
23/03/2025, 18:01:30.342 - warn: Cannot start update, queue is paused
23/03/2025, 18:01:30.342 - debug: [RELEASE HOOK] hook not defined in configuration, skipping 
{ release: 'dofus3', gameUid: 'dofus', hook: 'pre_update' }
23/03/2025, 18:01:30.342 - info: [KPI] gameUpdate 
{
  type: 'REPAIR',
  funnelStep: 'START',
  gameUid: 'dofus',
  releaseName: 'dofus3',
  autoUpgrade: true,
  sourceVersion: false,
  targetVersion: '6.0_3.0.50.47',
  reason: 'dirty release',
  downloadSpeed: NaN,
  updateSize: 0,
  updateFiles: 0
}
23/03/2025, 18:01:30.343 - debug: [KPI] event 677 added
23/03/2025, 18:01:30.501 - debug: [KPI] 5 event(s) sent
```
