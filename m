From: "callyral" <callyral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Krita: No LADSPA plugins were found!
Date: Tue, 02 Jul 2024 14:21:59 +0000
Message-ID: <306410.c2203357931@nixpkgs.nixlore.dev>
In-Reply-To: <306410@nixpkgs.nixlore.dev>
References: <306410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/306410#issuecomment-2203357931
X-GitHub-Login: callyral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe you simply need to install more font packages?

After searching online about fontconfig, I got the appimage to work properly by setting `FONTCONFIG_PATH` to `/etc/fonts`.

Still, even in the appimage it looks like something is broken now, so I'm no longer sure if it's a Krita bug, a bug related to the way compilation is done in nixpkgs, or a bug related to filesystem paths.

Here's the error (in the appimage) when selecting an MP3 file (it still happens when you filter for MP3s):
```
krita.lib.widgetutils: KoFileDialog: No default suffix for 'All supported formats'
mlt_repository_init: no plugins found in "/builds/dkazakov/krita-deps-management/ext_mlt/_install/lib/mlt-7"
```
Then, Krita 5.2.3 (appimage) crashes.

Compare this to the full error in the Nix (which is version 5.2.2, I don't know if the version's relevant):
```
krita.lib.widgetutils: KoFileDialog: No default suffix for 'All supported formats' # <- this also happens
No LADSPA plugins were found! # <- this does not happen in the appimage

Check your LADSPA_PATH environment variable. # <- neither does this
# these do not appear in the appimage's console output ↓
SAFE ASSERT (krita): "qEnvironmentVariableIsSet("MLT_REPOSITORY")" in file /build/krita-5.2.2/libs/ui/KisPlaybackEngineMLT.cpp, line 363
SAFE ASSERT (krita): "qEnvironmentVariableIsSet("MLT_PROFILES_PATH")" in file /build/krita-5.2.2/libs/ui/KisPlaybackEngineMLT.cpp, line 364
SAFE ASSERT (krita): "qEnvironmentVariableIsSet("MLT_PRESETS_PATH")" in file /build/krita-5.2.2/libs/ui/KisPlaybackEngineMLT.cpp, line 365
Warning: Invalid MLT producer for file:  file->absoluteFilePath() = "/home/cally/file.wav"  Falling back to audio-less playback.
ASSERT (krita): "producer->is_valid()" in file /build/krita-5.2.2/libs/ui/KisPlaybackEngineMLT.cpp, line 372
fish: Job 1, 'krita' terminated by signal SIGABRT (Abort)
```
Here is [Krita's compilation documentation](https://docs.krita.org/en/untranslatable_pages/building_krita.html#building-on-linux) which is probably relevant. It recommends Docker, I don't know how Krita is compiled in nixpkgs though.
