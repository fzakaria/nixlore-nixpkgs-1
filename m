From: "SharzyL" <SharzyL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telegram-desktop: build on Darwin
Date: Mon, 20 Nov 2023 16:13:47 +0000
Message-ID: <268592.rc1399438940@nixpkgs.nixlore.dev>
In-Reply-To: <268592.rc1399419670@nixpkgs.nixlore.dev>
References: <268592@nixpkgs.nixlore.dev> <268592.rc1399419670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268592#discussion_r1399438940
X-GitHub-Login: SharzyL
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

A patch of removing lines would be a little bit smaller I think. But not a big problem hence completely ok to keep the patch as what it is now.
