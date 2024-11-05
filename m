From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: mention possible integration with pulseaudio
Date: Tue, 05 Nov 2024 11:09:44 +0000
Message-ID: <353789.rc1829167252@nixpkgs.nixlore.dev>
In-Reply-To: <353789.patch.2415e26111a9@nixpkgs.nixlore.dev>
References: <353789@nixpkgs.nixlore.dev> <353789.patch.2415e26111a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353789#discussion_r1829167252
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -332,7 +332,7 @@ in {
>        {
>          # JACK intentionally not checked, as PW-on-JACK setups are a thing that some people may want
>          assertion = (cfg.alsa.enable || cfg.pulse.enable) -> cfg.audio.enable;
> -        message = "Using PipeWire's ALSA/PulseAudio compatibility layers requires running PipeWire as the sound server. Set `services.pipewire.audio.enable` to true.";
> +        message = "Using PipeWire's ALSA/PulseAudio compatibility layers requires running PipeWire as the sound server. Set `services.pipewire.audio.enable` to true, or set both `services.pipewire.pulse.alsa.enable` and `services.pipewire.pulse.alsa.enable` to false if you wish to use pipewire only for compositor.";

```suggestion
        message = "Using PipeWire's ALSA/PulseAudio compatibility layers requires running PipeWire as the sound server. Set `services.pipewire.audio.enable` to true, or set both `services.pipewire.alsa.enable` and `services.pipewire.pulse.enable` to false if you wish to use pipewire only for compositor.";
```
