From: "stellessia" <stellessia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] materialgram: init at 5.4.1.1
Date: Mon, 19 Aug 2024 14:55:44 +0000
Message-ID: <321531.c2296781450@nixpkgs.nixlore.dev>
In-Reply-To: <321531@nixpkgs.nixlore.dev>
References: <321531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321531#issuecomment-2296781450
X-GitHub-Login: stellessia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Aleksanaa 
> @incycledream could you help me to test it? I'm a little afraid of my telegram account disappearing again. Just `nixpkgs-review pr 321531` and run the executable.

I got an error while building
```
warning: The interpretation of store paths arguments ending in `.drv` recently changed. If this command is now failing try again with '/nix/store/dnc2xnz6d2279iiaalx9bsysd1hwb2dd-materialgram-5.2.1.1.drv^*'
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/kf7na7f3lymipzbirhnpyf4s9dbqj7kv-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
applying patch /nix/store/3irbx4ih9kcwwfdpsv9i6n96dn0pa1q2-macos.patch
patching file Telegram/SourceFiles/platform/mac/overlay_widget_mac.mm
patching file Telegram/lib_base/base/platform/mac/base_battery_saving_mac.mm
patching file Telegram/lib_webrtc/webrtc/platform/mac/webrtc_environment_mac.mm
patching file Telegram/lib_webview/webview/platform/mac/webview_mac.mm
Hunk #1 succeeded at 342 with fuzz 2 (offset 28 lines).
Hunk #2 succeeded at 702 (offset 42 lines).
applying patch /nix/store/8paj2qx3abvp2mpd1y0llbknqir6ssvf-scheme.patch
patching file Telegram/SourceFiles/core/application.cpp
Hunk #1 FAILED at 421.
1 out of 1 hunk FAILED -- saving rejects to file Telegram/SourceFiles/core/application.cpp.rej
```
Here's the rej file:
```
--- Telegram/SourceFiles/core/application.cpp
+++ Telegram/SourceFiles/core/application.cpp
@@ -421,7 +421,6 @@ void Application::run() {
 
 void Application::autoRegisterUrlScheme() {
 	if (!OptionSkipUrlSchemeRegister.value()) {
-		InvokeQueued(this, [] { RegisterUrlScheme(); });
 	}
 }
 
```
Here's the application.cpp:
https://snips.sh/f/j4SnXH2nVY?r=1
