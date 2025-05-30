From: "zzzealed" <zzzealed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_dorion:_5.0.1_=E2=86=92_6.7.1;_dorion:_build_fr?= =?utf-8?q?om_source?=
Date: Fri, 30 May 2025 09:11:34 +0000
Message-ID: <265771.c2921730971@nixpkgs.nixlore.dev>
In-Reply-To: <265771@nixpkgs.nixlore.dev>
References: <265771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265771#issuecomment-2921730971
X-GitHub-Login: zzzealed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 25.05, Plasma 6.3.5 & Nvidia GPU + Wayland

Tried using with `nix run github:nixos/nixpkgs/pull/265771/head#dorion` but got error:
```
$ nix run github:nixos/nixpkgs/pull/265771/head#dorion
[2025-05-30 10:25:30] Are we portable? false
[2025-05-30 10:25:30] Starting Dorion version v6.7.1
[2025-05-30 10:25:30] Opening Discord default
[2025-05-30 10:25:31] Joining (load_mods_js)...
[2025-05-30 10:25:31] Plugins updated
[2025-05-30 10:25:31] Multi-instance disabled, registering single instance plugin...
[2025-05-30 10:25:31] Extensions are unsupported on non-Windows platforms!
[2025-05-30 10:25:31] Loading plugins...
[2025-05-30 10:25:31] Preload only: true
[2025-05-30 10:25:31] Starting OS accent subscriber...
[2025-05-30 10:25:31] Starting global keybind watcher...
[2025-05-30 10:25:31] Autolaunch enabled: false
[2025-05-30 10:25:31] Accent color changed Some(Srgba { red: 0.2078431397676468, green: 0.6235294342041016, blue: 0.1411764770746231, alpha: 1.0 })
Gdk-Message: 10:25:32.384: Error 71 (Protocol error) dispatching to Wayland display.
```

Using `GDK_BACKEND=x11 nix run github:nixos/nixpkgs/pull/265771/head#dorion` got me:
```
$ GDK_BACKEND=x11 nix run github:nixos/nixpkgs/pull/265771/head#dori
[2025-05-30 11:01:59] Are we portable? false
[2025-05-30 11:01:59] Starting Dorion version v6.7.1
[2025-05-30 11:01:59] Opening Discord default
[2025-05-30 11:01:59] Joining (load_mods_js)...
[2025-05-30 11:01:59] Plugins updated
[2025-05-30 11:02:00] Multi-instance disabled, registering single instance plugin...
[2025-05-30 11:02:00] Extensions are unsupported on non-Windows platforms!
[2025-05-30 11:02:00] Loading plugins...
[2025-05-30 11:02:00] Preload only: true
[2025-05-30 11:02:00] Starting OS accent subscriber...
[2025-05-30 11:02:00] Starting global keybind watcher...
[2025-05-30 11:02:00] Autolaunch enabled: false
[2025-05-30 11:02:00] Accent color changed Some(Srgba { red: 0.2078431397676468, green: 0.6235294342041016, blue: 0.1411764770746231, alpha: 1.0 })
Failed to create GBM buffer of size 800x600: Invalid argument
[2025-05-30 11:02:00] Loading plugins...
[2025-05-30 11:02:00] Preload only: false
Failed to create GBM buffer of size 800x600: Invalid argument
[2025-05-30 11:02:02] Setting notification count: 0
[2025-05-30 11:02:02] Setting tray icon to default
[2025-05-30 11:02:03] PTT enabled: "{\"state\":false}"
[2025-05-30 11:02:03] Checking for updates...
[2025-05-30 11:02:03] Checking for updates...
```
Which gave me an empty window. Likely because of `Failed to create GBM buffer of size 800x600: Invalid argument`, like described [here](https://github.com/NixOS/nixpkgs/issues/400268#issuecomment-2836295827).
