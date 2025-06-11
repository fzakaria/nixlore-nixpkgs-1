From: "scribblemaniac" <scribblemaniac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pencil2d: ffmpeg dependency missing
Date: Wed, 11 Jun 2025 09:53:12 +0000
Message-ID: <411051.c2962010777@nixpkgs.nixlore.dev>
In-Reply-To: <411051@nixpkgs.nixlore.dev>
References: <411051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/411051#issuecomment-2962010777
X-GitHub-Login: scribblemaniac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the tips. I can confirm that your PR (#415260 not #415250) fixes this issue for me. 👍 

However, now that I can import audio, I notice that the sound clips aren't playing. When you import a sound into Pencil2D, it converts it using ffmpeg to a wav for internal storage and then adds it to the project. The conversion is successful. but the sound clips are only a single frame long (normally they will expand to the length of the sound clip) and do not produce any audio during playback. This suggests it's likely an issue with QtMultimedia's gstreamer backend. It's not producing any warnings or errors, so unfortunately I don't really know anything more about what could be wrong. Perhaps you also need to set `GST_PLUGIN_PATH`/`GST_PLUGIN_SYSTEM_PATH` in the wrapper?
