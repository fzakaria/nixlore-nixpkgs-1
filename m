From: "jwillikers" <jwillikers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: mention possible integration with pulseaudio
Date: Tue, 05 Nov 2024 15:51:13 +0000
Message-ID: <353789.rc1829598388@nixpkgs.nixlore.dev>
In-Reply-To: <353789.rc1829224428@nixpkgs.nixlore.dev>
References: <353789@nixpkgs.nixlore.dev> <353789.rc1829224428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353789#discussion_r1829598388
X-GitHub-Login: jwillikers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/pipewire/pipewire.nix b/nixos/modules/services/desktops/pipewire/pipewire.nix
> @@ -332,7 +332,7 @@ in {
>        {
>          # JACK intentionally not checked, as PW-on-JACK setups are a thing that some people may want
>          assertion = (cfg.alsa.enable || cfg.pulse.enable) -> cfg.audio.enable;
> -        message = "Using PipeWire's ALSA/PulseAudio compatibility layers requires running PipeWire as the sound server. Set `services.pipewire.audio.enable` to true.";
> +        message = "Using PipeWire's ALSA/PulseAudio compatibility layers requires running PipeWire as the sound server. Set `services.pipewire.audio.enable` to true, or set both `services.pipewire.pulse.enable` and `services.pipewire.alsa.enable` to false if you wish to use pipewire only for compositor.";

The `or` there might be a little confusing based on interpretation. I think starting the sentence with `Either` might help distinguish the meaning a bit more. A couple tweaks may further disambiguate. Kinda like the following maybe?

```suggestion
        message = "Using PipeWire's ALSA/PulseAudio compatibility layers requires running PipeWire as the sound server. Either set `services.pipewire.audio.enable` to true to enable audio support, or set both `services.pipewire.pulse.enable` and `services.pipewire.alsa.enable` to false to use pipewire exclusively for the compositor.";
```
