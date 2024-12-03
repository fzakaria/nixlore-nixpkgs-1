From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pied: init at 0.3.0
Date: Tue, 03 Dec 2024 20:22:57 +0000
Message-ID: <357976.c2515476895@nixpkgs.nixlore.dev>
In-Reply-To: <357976@nixpkgs.nixlore.dev>
References: <357976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357976#issuecomment-2515476895
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I couldn't run the voice samples, because it looks like like some other plugins were missing too.
> 
> According to the [appimage build info](https://github.com/Elleo/pied/blob/6fe5556c296e29d67108b6a9d9440415a57a783e/appimage/AppImageBuilder.yml#L39-L41), `gst_all_1.gst-plugins-good` and `gst_all_1.gst-plugins-bad` are also needed.
> 
> However, even after adding them, I still couldn't run the audio samples, because I was getting this error:
> 
> ```
> flutter: AudioPlayers Exception: AudioPlayerException(
> 	UrlSource(url: https://huggingface.co/rhasspy/piper-voices/resolve/v1.0.0/en/en_US/amy/low/samples/speaker_0.mp3?download=true),
> 	PlatformException(LinuxAudioError, Failed to set source. For troubleshooting, see: https://github.com/bluefireteam/audioplayers/blob/main/troubleshooting.md, Internal data stream error. (Domain: gst-stream-error-quark, Code: 1), null)
> [ERROR:flutter/runtime/dart_vm_initializer.cc(40)] Unhandled Exception: PlatformException(LinuxAudioError, Failed to set source. For troubleshooting, see: https://github.com/bluefireteam/audioplayers/blob/main/troubleshooting.md, Internal data stream error. (Domain: gst-stream-error-quark, Code: 1), null)
> ```
> 
> Does this happen for anyone else? Or do I just have a weird audio setup somehow?

I just got the same error after building with the patch, after adding the `gst_all_1.gst-plugin-good` and the ` gst_all_1.gst-plugin-bad` it works with all the audio samples.
