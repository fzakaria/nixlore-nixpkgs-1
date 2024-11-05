From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pipewire: mention possible integration with pulseaudio
Date: Tue, 05 Nov 2024 14:52:48 +0000
Message-ID: <353789.rc1829497525@nixpkgs.nixlore.dev>
In-Reply-To: <353789.rc1829223214@nixpkgs.nixlore.dev>
References: <353789@nixpkgs.nixlore.dev> <353789.rc1829223214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353789#discussion_r1829497525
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

> Would `video` be a bit easier to understand here compared to `compositor`?

Hmm I agree that the term compositor is a bit too contextual, but `video` is too inaccurate IMO and a bit confusing - people might think it may only be related to video displaying programs like `vlc`, and not the basic functionality of the desktop environment etc. I'd prefer to be accurate and less immediately clear for inexperienced users, but I'm open to hear other suggestions.
