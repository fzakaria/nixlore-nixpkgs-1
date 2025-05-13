From: "llego" <llego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python3.pkgs.silero-vad on aarch64-linux
Date: Tue, 13 May 2025 19:49:08 +0000
Message-ID: <393505.c2877771909@nixpkgs.nixlore.dev>
In-Reply-To: <393505@nixpkgs.nixlore.dev>
References: <393505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/393505#issuecomment-2877771909
X-GitHub-Login: llego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You can circumvent the dependency by disabling vad.

I removed the `--vad-threshold=0.5` flag but I still get an error. Even though I'm trying to rebuild using `NIXPKGS_ALLOW_BROKEN=1 nh os switch -- --impure` 

I'm attaching a log file from `nix log /nix/store/wcz3w7bnnj67g9w5bjhm9w55a20fqskq-python3.12-pysilero-vad-2.0.0.drv` if it's any help: [pastebin](https://pastebin.com/B3fcHdDe)

Here's my current config:
```
  services.wyoming.satellite = {
    enable = true;
    name = "Kökets Wyoming Satellite";
    user = username;
    uri = "tcp://0.0.0.0:10700";
    sounds.awake = builtins.fetchurl {
      url = "https://github.com/rhasspy/wyoming-satellite/raw/master/sounds/awake.wav";
      sha256 = "6b25dd2abaf7537865222ca9fd6e14fbf723458526fb79bbe29d8261d1320724";
    };
    sounds.done = builtins.fetchurl {
      url = "https://github.com/rhasspy/wyoming-satellite/raw/master/sounds/done.wav";
      sha256 = "bc5c914bfa860a77fa9d88ac2d96601adfede578cf146637ec98b5688911a951";
    };
    extraArgs = [
      "--debug"
      "--mic-command 'arecord -D plughw:CARD=ArrayUAC10,DEV=0 -r 16000 -c 1 -f S16_LE -t raw'"
      "--snd-command 'aplay -D sysdefault:CARD=vc4hdmi1 -r 22050 -c 1 -f S16_LE -t raw'"
      "--wake-uri 'tcp://127.0.0.1:10400'"
      "--wake-word-name 'ok_nabu'"
    ];
  };

  services.wyoming.openwakeword = {
    enable = true;
    preloadModels = [ "ok_nabu" ];
    uri = "tcp://0.0.0:10400";
    extraArgs = ["--debug"];
  };
```
