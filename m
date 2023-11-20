From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: build on Darwin
Date: Mon, 20 Nov 2023 16:15:52 +0000
Message-ID: <268592.rc1399442389@nixpkgs.nixlore.dev>
In-Reply-To: <268592.rc1399419670@nixpkgs.nixlore.dev>
References: <268592@nixpkgs.nixlore.dev> <268592.rc1399419670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268592#discussion_r1399442389
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/macos.patch b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/macos.patch
> @@ -0,0 +1,69 @@
> [...]
> +index ef544803e9..69c61b3139 100644
> +--- a/Telegram/SourceFiles/platform/mac/overlay_widget_mac.mm
> ++++ b/Telegram/SourceFiles/platform/mac/overlay_widget_mac.mm
> +@@ -97,9 +97,11 @@ void MacOverlayWidgetHelper::updateStyles(bool fullscreen) {
> + 	[window setTitleVisibility:NSWindowTitleHidden];
> + 	[window setTitlebarAppearsTransparent:YES];
> + 	[window setStyleMask:[window styleMask] | NSWindowStyleMaskFullSizeContentView];
> ++#if 0

You can see that it skips some lines e.g. here
```
+#if 0
 	if (@available(macOS 12.0, *)) {
 		[center
 			addObserver: _observer
@@ -145,6 +146,7 @@ BatterySaving::BatterySaving(Fn<void()> changedCallback) {
 			name: NSProcessInfoPowerStateDidChangeNotification
 			object: nil];
 	}
+#endif
```
It won't be able to skip when removing the lines.
