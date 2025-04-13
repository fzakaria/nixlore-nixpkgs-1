From: "Aire-One" <Aire-One@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ankama-launcher: init at 3.12.24
Date: Sun, 13 Apr 2025 17:56:48 +0000
Message-ID: <337438.c2800053567@nixpkgs.nixlore.dev>
In-Reply-To: <337438@nixpkgs.nixlore.dev>
References: <337438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337438#issuecomment-2800053567
X-GitHub-Login: Aire-One
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, thank you for the work here! I have installed this package from the unstable branch (the launcher displays `v3.12.38`). I have similar issues than what was reported by others:

1. The launcher fails to start until I open it from the terminal with `APPIMAGE= ankama-launcher`.
2. Games cannot be installed, and keep displaying a "PRIORITIZE" button.

In the logs, there is the following error:
```
4/13/2025, 5:44:42 PM.489 - error: [1015 AUTO_UPDATER] error, Error: EROFS: read-only file system, unlink '/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/AppRun'
    at Object.unlinkSync (node:fs:1718:3)
    at doInstall (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:184:187044)
    at d.install (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:184:188547)
    at d.quitAndInstall (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:184:187827)
    at s.restartForUpdate (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:13:46595)
    at s.updateLauncher (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:13:46331)
    at d.<anonymous> (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:13:45394)
    at d.emit (node:events:394:28)
    at d.emit (node:domain:475:12)
    at dispatchUpdateDownloaded (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:71:77512) Error: EROFS: read-only file system, unlink '/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/AppRun'
    at Object.unlinkSync (node:fs:1718:3)
    at doInstall (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:184:187044)
    at d.install (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:184:188547)
    at d.quitAndInstall (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:184:187827)
    at s.restartForUpdate (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:13:46595)
    at s.updateLauncher (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:13:46331)
    at d.<anonymous> (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:13:45394)
    at d.emit (node:events:394:28)
    at d.emit (node:domain:475:12)
    at dispatchUpdateDownloaded (/nix/store/ymfn05cvbcd4wp425ah14ayaw3d9cv5d-ankama-launcher-3.12.38-extracted/resources/app.asar/main.js:71:77512)
```
So I guess the launcher tries to self update, but Nix Store immutability prevent it to proceed.

When I click on the "PRIORITIZE" button, I get the log:
```
4/13/2025, 5:46:46 PM.503 - warn: Cannot start update, queue is paused
```
By going through the menus to start a "repair" of the game, I get this more explicit log:
```
4/13/2025, 5:58:18 PM.0 - error: [1053 RELEASE] Error: Cannot update, an update is already running
```
I couldn't find a way to prevent the launcher from trying to self update.

Does the source URL from web.archive.org need to be updated for the launcher to be up-to-date and allow game's download?
