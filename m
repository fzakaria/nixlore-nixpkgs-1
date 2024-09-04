From: "matt1432" <matt1432@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ESPHome module: Failure to compile firmware because of DynamicUsers
Date: Wed, 04 Sep 2024 18:37:08 +0000
Message-ID: <339557.c2329734041@nixpkgs.nixlore.dev>
In-Reply-To: <339557@nixpkgs.nixlore.dev>
References: <339557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/339557#issuecomment-2329734041
X-GitHub-Login: matt1432
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rhoriguchi

I'm not sure how I can compile the firmware manually, I keep getting `Permission denied: ...` even with `sudo -u esphome`.

However, I changed the ExecStart to the compile command and it only worked when `PLATFORMIO_CORE_DIR` pointed to `/var/lib/private/esphome/.platformio`.

All my nix code related to ESPHome is in my first message if that's what you asked.

This is my device config
```yaml
packages:
  remote_package: github://esphome/firmware/voice-assistant/m5stack-atom-echo.adopted.yaml@main

api:
  encryption:
    key: "xxx"

ota:
  - platform: esphome
    password: "xxx"

wifi:
  ssid: !secret wifi_ssid
  password: !secret wifi_password

  manual_ip:
    static_ip: 192.168.0.92
    gateway: 192.168.0.1
    subnet: 255.255.255.0

  ap:
    ssid: "Esp1 Fallback Hotspot"
    password: "xxx"
```
