From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: mention possible integration with pulseaudio
Date: Tue, 05 Nov 2024 15:38:31 +0000
Message-ID: <353789.rc1829575522@nixpkgs.nixlore.dev>
In-Reply-To: <353789.rc1829224428@nixpkgs.nixlore.dev>
References: <353789@nixpkgs.nixlore.dev> <353789.rc1829224428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353789#discussion_r1829575522
X-GitHub-Login: doronbehar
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

> Did you mean `false` there?

No, note how that `audio.enable` stayed `true` in the diff. The syntax of the assertion's logic is not clear on a first glance, but if I understand correctly, the message is being thrown according to the following truth table:

| `audio.enable`     | `alsa.enable`      | `pulse.enable`     | `throw`ing?        |
|--------------------|--------------------|--------------------|--------------------|
| :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: | :x:                |
| :heavy_check_mark: | :heavy_check_mark: | :x:                | :x:                |
| :heavy_check_mark: | :x:                | :heavy_check_mark: | :x:                |
| :heavy_check_mark: | :x:                | :x:                | :heavy_check_mark: (unless e.g `jack.enable==true`) |
| :x:                | :heavy_check_mark: | :heavy_check_mark: | :heavy_check_mark: |
| :x:                | :heavy_check_mark: | :x:                | :heavy_check_mark: |
| :x:                | :x:                | :heavy_check_mark: | :heavy_check_mark: |
| :x:                | :x:                | :x:                | :x:, and this is in-communicated possibility                 |
