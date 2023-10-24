From: "M-Gregoire" <M-Gregoire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] feat: Add catchuptvandmore and dependencies
Date: Tue, 24 Oct 2023 08:57:47 +0000
Message-ID: <262693.c1776801800@nixpkgs.nixlore.dev>
In-Reply-To: <262693@nixpkgs.nixlore.dev>
References: <262693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/262693#issuecomment-1776801800
X-GitHub-Login: M-Gregoire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for both your fixups and your explanations/documentation! This helped a lot. I was able to fix a few things I just pushed.

I'm still encountering an issue with some videos: the addon downloads the `ChromeOS` image to extract WidevineCDM  to read some contents, which fails:
```
2023-10-24 10:43:34.367 T:7322  warning <general>: [script.module.inputstreamhelper] Recursively create directory '/home/kodi/.kodi/userdata/addon_data/script.module.inputstreamhelper/backup/'.
2023-10-24 10:43:37.517 T:7322  warning <general>: [script.module.inputstreamhelper] Downloading ChromeOS image for Widevine: trogdor (15572.63.0)
2023-10-24 10:43:37.918 T:1833     info <general>: Loading skin file: DialogConfirm.xml, load type: KEEP_IN_MEMORY
2023-10-24 10:48:18.273 T:7322  warning <general>: [script.module.inputstreamhelper] Recursively create directory '/home/kodi/.kodi/userdata/addon_data/script.module.inputstreamhelper/backup/15572.63.0/'.
2023-10-24 10:48:18.356 T:7322  warning <general>: [script.module.inputstreamhelper] Recursively create directory '/home/kodi/.kodi/cdm/'.
2023-10-24 10:48:18.357 T:7322  warning <general>: [script.module.inputstreamhelper] Hardlink file '/home/kodi/.kodi/userdata/addon_data/script.module.inputstreamhelper/backup/15572.63.0/config.json' to '/home/kodi/.kodi/cdm/config.json'.
2023-10-24 10:48:18.360 T:7322  warning <general>: [script.module.inputstreamhelper] Hardlink file '/home/kodi/.kodi/userdata/addon_data/script.module.inputstreamhelper/backup/15572.63.0/libwidevinecdm.so' to '/home/kodi/.kodi/cdm/libwidevinecdm.so'.
2023-10-24 10:48:18.363 T:7322  warning <general>: [script.module.inputstreamhelper] Hardlink file '/home/kodi/.kodi/userdata/addon_data/script.module.inputstreamhelper/backup/15572.63.0/recovery.json' to '/home/kodi/.kodi/cdm/recovery.json'.
2023-10-24 10:48:18.430 T:7322  critical <general>: [script.module.inputstreamhelper] ['ldd', '/home/kodi/.kodi/cdm/libwidevinecdm.so'] cmd failed.
2023-10-24 10:48:18.431 T:7322  critical <general>: [script.module.inputstreamhelper] Failed to check for missing Widevine libraries.
2023-10-24 10:48:18.901 T:1997     info <general>: CActiveAESink::OpenSink - initialize sink
```
So I've tried manually running the command that fails:
```
$ ldd /home/kodi/.kodi/cdm/libwidevinecdm.so
/home/kodi/.kodi/cdm/libwidevinecdm.so: error while loading shared libraries: /home/kodi/.kodi/cdm/libwidevinecdm.so: DT_RELR without GLIBC_ABI_DT_RELR dependency
```
I'm not quite sure how to fix this issue unfortunately. I'll try to take some time to look into it but any idea is welcome.
