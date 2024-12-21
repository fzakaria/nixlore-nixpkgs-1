From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] switchaudio-osx: init at 1.2.2
Date: Sat, 21 Dec 2024 04:57:10 +0000
Message-ID: <365581.rc1894556738@nixpkgs.nixlore.dev>
In-Reply-To: <365581.patch.1af4af87cb1e@nixpkgs.nixlore.dev>
References: <365581@nixpkgs.nixlore.dev> <365581.patch.1af4af87cb1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365581#discussion_r1894556738
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sw/switchaudio-osx/package.nix b/pkgs/by-name/sw/switchaudio-osx/package.nix
> @@ -0,0 +1,54 @@
> [...]
> +      --replace-fail ".mElement   = kAudioObjectPropertyElementMain," \
> +      "
> +       #ifndef MAC_OS_VERSION_12_0
> +       .mElement   = kAudioObjectPropertyElementMaster,
> +       #else
> +       .mElement   = kAudioObjectPropertyElementMain,
> +       #endif"
> +  '';

```suggestion
  patches = [
    # Patch to fix running on earlier version of macOS
    # https://github.com/deweller/switchaudio-osx/pull/65 
    ./001-macos-legacy-support.patch 
  ];
```
Then add a patch
```diff
From 02803f510bae37eac88b0168ff887bdf7d71a7f0 Mon Sep 17 00:00:00 2001
From: James Woglom <j@wogloms.net>
Date: Wed, 1 May 2024 00:36:14 -0400
Subject: [PATCH] Fix build when run on pre-macOS Monterey

---
 audio_switch.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/audio_switch.c b/audio_switch.c
index 814edce..a064c3e 100644
--- a/audio_switch.c
+++ b/audio_switch.c
@@ -715,7 +715,11 @@ OSStatus setMute(ASDeviceType typeRequested, ASMuteType muteRequested) {
     AudioObjectPropertyAddress propertyAddress = {
         .mSelector  = kAudioDevicePropertyMute,
         .mScope     = scope,
+        #ifndef MAC_OS_VERSION_12_0
+        .mElement   = kAudioObjectPropertyElementMaster,
+        #else
         .mElement   = kAudioObjectPropertyElementMain,
+        #endif
     };
 
     UInt32 muted = (UInt32)muteRequested;
```
