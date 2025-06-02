From: "evq" <evq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wyoming-satellite: fix override to use dependencies
Date: Mon, 02 Jun 2025 17:59:16 +0000
Message-ID: <411891.c2931840372@nixpkgs.nixlore.dev>
In-Reply-To: <411891@nixpkgs.nixlore.dev>
References: <411891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411891#issuecomment-2931840372
X-GitHub-Login: evq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt https://gist.github.com/evq/1d30195c0535e88445b28b797ef91ad8

edit: and config for good measure:
```
  services.wyoming.satellite = {
    enable = true;
    vad.enable = false;
    name = "sat";
    user = "wyoming-satellite";
    uri = "tcp://0.0.0.0:10700";
    extraArgs = [
      "--wake-word-name=ok_nabu"
      "--wake-uri=tcp://127.0.0.1:10400"
      "--detection-command=${detectionScript}"
      "--synthesize-command=${synthesizeScript}"
      "--timer-finished-command=${timerScript}"
    ];
    microphone = {
      command = "arecord -D default:CARD=ArrayUAC10 -r 16000 -c 1 -f S16_LE -t raw";
      autoGain = 5;
      noiseSuppression = 2;
    };
    sound = {
      command = "aplay -r 22050 -c 1 -f S16_LE -t raw";
    };
  };
```
