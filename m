From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: winetricks GUI does not open
Date: Thu, 10 Jul 2025 11:31:30 +0000
Message-ID: <423767.c3057063110@nixpkgs.nixlore.dev>
In-Reply-To: <423767@nixpkgs.nixlore.dev>
References: <423767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/423767#issuecomment-3057063110
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the log with umu disabled. Also on Plasma, and KDialog comes up:
```
Executing cd /home/keenan/.config/heroic/tools

Done

Done

Executing cd /home/keenan/.config/heroic/tools

setHighDpiScaleFactorRoundingPolicy must be called before creating the QGuiApplication instance

QThreadStorage: entry 9 destroyed before end of thread 0x1c3bb470
QThreadStorage: entry 4 destroyed before end of thread 0x1c3bb470
QThreadStorage: entry 3 destroyed before end of thread 0x1c3bb470

winetricks GUI enabled, using kdialog 25.04.3

Executing cd /home/keenan/.config/heroic/tools

setHighDpiScaleFactorRoundingPolicy must be called before creating the QGuiApplication instance

QThreadStorage: entry 9 destroyed before end of thread 0x1c3bb470
QThreadStorage: entry 4 destroyed before end of thread 0x1c3bb470
QThreadStorage: entry 3 destroyed before end of thread 0x1c3bb470

winetricks GUI enabled, using kdialog 25.04.3

------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------

setHighDpiScaleFactorRoundingPolicy must be called before creating the QGuiApplication instance

Executing cd /home/keenan/.config/heroic/tools

setHighDpiScaleFactorRoundingPolicy must be called before creating the QGuiApplication instance

QThreadStorage: entry 9 destroyed before end of thread 0x1c3bb470
QThreadStorage: entry 4 destroyed before end of thread 0x1c3bb470
QThreadStorage: entry 3 destroyed before end of thread 0x1c3bb470

winetricks GUI enabled, using kdialog 25.04.3

------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------

setHighDpiScaleFactorRoundingPolicy must be called before creating the QGuiApplication instance

Using winetricks 20250102-next - sha256sum: cad07aa4609655d3197b044549a9bb5498d9fd43a6f9b22c6927e18c4f3f669e with wine-10.0 (Staging) and WINEARCH=win64

Executing cd /home/keenan/.config/heroic/tools

setHighDpiScaleFactorRoundingPolicy must be called before creating the QGuiApplication instance

QThreadStorage: entry 9 destroyed before end of thread 0x1c3bb470
QThreadStorage: entry 4 destroyed before end of thread 0x1c3bb470
QThreadStorage: entry 3 destroyed before end of thread 0x1c3bb470

winetricks GUI enabled, using kdialog 25.04.3

------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------

setHighDpiScaleFactorRoundingPolicy must be called before creating the QGuiApplication instance

Using winetricks 20250102-next - sha256sum: cad07aa4609655d3197b044549a9bb5498d9fd43a6f9b22c6927e18c4f3f669e with wine-10.0 (Staging) and WINEARCH=win64

setHighDpiScaleFactorRoundingPolicy must be called before creating the QGuiApplication instance

x:  100   y:  100   w:  600   h:  400
```

I also tried removing the umu overlay I have, adding zenity to `extraPkgs`/`extraLibraries` for umu-launcher and heroic, and downgraded Proton versions. Not sure why it tries to launch zenity when umu is enabled. Interesting that it's launching for you; I don't think I do anything [too weird](https://github.com/keenanweaver/nix-config/blob/main/modules/apps/heroic/default.nix).
