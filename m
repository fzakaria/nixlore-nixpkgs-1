From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg: Patch for compatibility with 10.12 AVFoundation
Date: Sat, 20 Jul 2024 20:45:43 +0000
Message-ID: <328424.rc1685533361@nixpkgs.nixlore.dev>
In-Reply-To: <328424.rc1685532603@nixpkgs.nixlore.dev>
References: <328424@nixpkgs.nixlore.dev> <328424.rc1685532603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328424#discussion_r1685533361
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ffmpeg/0001-avfoundation.m-macOS-SDK-10.12-compatibility.patch b/pkgs/development/libraries/ffmpeg/0001-avfoundation.m-macOS-SDK-10.12-compatibility.patch
> @@ -0,0 +1,25 @@
> [...]
> +--- a/libavdevice/avfoundation.m
> ++++ b/libavdevice/avfoundation.m
> +@@ -762,7 +762,7 @@ static int get_audio_config(AVFormatContext *s)
> +     return 0;
> + }
> +
> +-static NSArray* getDevicesWithMediaType(AVMediaType mediaType) {
> ++static NSArray* getDevicesWithMediaType(NSString * mediaType) {

It looks like `AVMediaType` was introduced in 10.13, and is [documented as an alias](https://developer.apple.com/documentation/avfoundation/avmediatype?language=objc), so probably for a while unless there’s explicit notice that depending on it being an alias is deprecated?
