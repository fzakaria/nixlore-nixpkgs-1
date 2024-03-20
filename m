From: "pwntester" <pwntester@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: esphome: Component not found: font.
Date: Wed, 20 Mar 2024 09:22:57 +0000
Message-ID: <272334.c2009105293@nixpkgs.nixlore.dev>
In-Reply-To: <272334@nixpkgs.nixlore.dev>
References: <272334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/272334#issuecomment-2009105293
X-GitHub-Login: pwntester
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem here. Im using Esphome CLI on a mac with the following yaml:

```
esphome:
  name: esp32-s3-box-3
  friendly_name: ESP32 S3 Box 3
  name_add_mac_suffix: false

packages:
  esphome.voice-assistant: github://esphome/firmware/wake-word-voice-assistant/esp32-s3-box-3.yaml@main

logger:

api:
  encryption:
    key: !secret api_encryption_key

ota:
  safe_mode: true
  reboot_timeout: 10min
  num_attempts: 5
  password: !secret ota_password

wifi:
  ssid: !secret wifi_ssid
  password: !secret wifi_password
  ap:
    ssid: TEST
    password: !secret ap_password 

captive_portal:
```

And Im getting:

```
Failed config

image: [source .esphome/packages/c46f54c1/wake-word-voice-assistant/esp32-s3-box-3.yaml:415]

  Component not found: image.

...

display.ili9xxx: [source .esphome/packages/c46f54c1/wake-word-voice-assistant/esp32-s3-box-3.yaml:513]

  Please install the pillow python package to use this feature. (pip install "pillow==10.2.0").

...
```

I have pillow 10.2.0 installed:

```
❯ pip list | grep pillow
pillow                   10.2.0
```
