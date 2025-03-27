From: "joeljosephreji" <joeljosephreji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: --start-minimized flag still spawning a window
Date: Thu, 27 Mar 2025 01:22:07 +0000
Message-ID: <386653.c2756180708@nixpkgs.nixlore.dev>
In-Reply-To: <386653@nixpkgs.nixlore.dev>
References: <386653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386653#issuecomment-2756180708
X-GitHub-Login: joeljosephreji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I am still having this issue though. I provide `discord` and `hyprland` logs so that it might help in the investigation.

`hyprctl clients` output when this window is spawned:
```
Window 350d8200 ->  - Discord:
	mapped: 1
	hidden: 0
	at: 967,63
	size: 941,1005
	workspace: 10 (10 )
	floating: 0
	pseudo: 0
	monitor: 0
	class: discord
	title:  - Discord
	initialClass: discord
	initialTitle: Discord
	pid: 9599
	xwayland: 0
	pinned: 0
	fullscreen: 0
	fullscreenClient: 0
	grouped: 0
	tags: 
	swallowing: 0
	focusHistoryID: 2
	inhibitingIdle: 0
```

Discord logs when running `discord --start-minimized`:
```
[Nix] Disabling updates already done
Discord 0.0.88
Starting app.
Starting updater.
3/27/2025, 12:16:04 PM GMT+11 [Modules] Modules initializing
3/27/2025, 12:16:04 PM GMT+11 [Modules] Distribution: remote
3/27/2025, 12:16:04 PM GMT+11 [Modules] Host updates: disabled
3/27/2025, 12:16:04 PM GMT+11 [Modules] Module updates: enabled
3/27/2025, 12:16:04 PM GMT+11 [Modules] Module install path: /home/user/.config/discord/0.0.88/modules
3/27/2025, 12:16:04 PM GMT+11 [Modules] Module installed file path: /home/user/.config/discord/0.0.88/modules/installed.json
3/27/2025, 12:16:04 PM GMT+11 [Modules] Module download path: /home/user/.config/discord/0.0.88/modules/pending
splashScreen.initSplash(true)
CDM component API found
blackbox: 3/27/2025, 12:16:04 PM GMT+11 0 

----------------------------------------------
CDM completed with status: cdm-ready-success
blackbox: 3/27/2025, 12:16:04 PM GMT+11 1 Discord starting: {"releaseChannel":"stable","version":"0.0.88"}, modulepath: /home/user/.config/discord/0.0.88/modules
blackbox: 3/27/2025, 12:16:04 PM GMT+11 2 ✅ webContents.created web1 "index.html"
blackbox: 3/27/2025, 12:16:04 PM GMT+11 3 ✅ window.created win1 "discord"
12:16:04.869 › DiscordSplash.signalReady
splashScreen: SPLASH_SCREEN_READY
splashScreen.webContentsSend: SPLASH_SCREEN_QUOTE SPLASH_SCREEN_QUOTE [ 'Hold Tight — Loading Discord' ]
3/27/2025, 12:16:04 PM GMT+11 [Modules] No updates to install
splashScreen: no-pending-updates
3/27/2025, 12:16:04 PM GMT+11 [Modules] Host is up to date.
3/27/2025, 12:16:04 PM GMT+11 [Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
splashScreen: checking-for-updates
splashScreen.updateSplashState checking-for-updates checking-for-updates {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'checking-for-updates' } ]
12:16:04.881 › DiscordSplash.onStateUpdate: {"status":"checking-for-updates"}
12:16:04.881 › Splash.onStateUpdate: {"status":"checking-for-updates"}
3/27/2025, 12:16:04 PM GMT+11 [Modules] No module updates available.
splashScreen: update-check-finished true 0 false
splashScreen.launchMainWindow: false
Optional module ./ElectronTestRpc was not included.
splashScreen.updateSplashState launching launching {}
splashScreen.webContentsSend: SPLASH_UPDATE_STATE SPLASH_UPDATE_STATE [ { status: 'launching' } ]
blackbox: 3/27/2025, 12:16:04 PM GMT+11 4 ✅ webContents.created web2 ""
12:16:04.952 › DiscordSplash.onStateUpdate: {"status":"launching"}
12:16:04.953 › Splash.onStateUpdate: {"status":"launching"}
blackbox: 3/27/2025, 12:16:04 PM GMT+11 5 ✅ window.created win2 "Discord"
blackbox: 3/27/2025, 12:16:04 PM GMT+11 6 ✅ webContents.did-finish-load web1
12:16:05.894 › Splash.updateCountdownSeconds: undefined
```

I have provided the logs till the moment after the window is spawned.

This is how the window looks like:

![Image](https://github.com/user-attachments/assets/3f1f2852-fb0d-4c7b-b8dc-26b980b53b06)
