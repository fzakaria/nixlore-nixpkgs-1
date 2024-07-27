From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: prismlauncher: 1.20.5+ of minecraft (java 21) cannot locate libpipewire-0.3.so.0 (openal)
Date: Sat, 27 Jul 2024 11:44:49 +0000
Message-ID: <330154.c2254125573@nixpkgs.nixlore.dev>
In-Reply-To: <330154@nixpkgs.nixlore.dev>
References: <330154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/330154#issuecomment-2254125573
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce this, but based on my local `/tmp/openal.log`

```
[ALSOFT] (WW) Failed to load libpipewire-0.3.so.0
[ALSOFT] (WW) Failed to initialize backend "pipewire"
[ALSOFT] (II) Key pulse/spawn-server not found
[ALSOFT] (II) Initialized backend "pulse"
[ALSOFT] (II) Added "pulse" for playback
[ALSOFT] (II) Added "pulse" for capture
```

I can assume that it works in my case because i have `pipewire-pulse` enabled and we [include](https://github.com/NixOS/nixpkgs/blob/a1cc729dcbc31d9b0d11d86dc7436163548a9665/pkgs/games/prismlauncher/wrapper.nix#L99) libpulseaudio in the wrapper. Could you check for config for [services.pipewire.pulse.enable](https://search.nixos.org/options?channel=24.05&from=0&size=50&sort=relevance&type=packages&query=pipewire.pulse)? Another workaround is to go to instance settings>workarounds and check "Use system installation of OpenAL."

For maintainer: the top of the log output for Mojang's prebuild binaries reports

> [ALSOFT] (II) Supported backends: pipewire, pulse, alsa, oss, jack, port, null, wave

We should be linking libraries for all of these. I'll probably make a PR soon :p
