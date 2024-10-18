From: "chmanie" <chmanie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] tuxedo-keyboard: fix compilation for kernel 6.10 and 6.11
Date: Fri, 18 Oct 2024 00:18:28 +0000
Message-ID: <336633.c2420916161@nixpkgs.nixlore.dev>
In-Reply-To: <336633@nixpkgs.nixlore.dev>
References: <336633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336633#issuecomment-2420916161
X-GitHub-Login: chmanie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Keksgesicht thank you, I tested it the way you described. Here are some logs, not sure if this is expected or not (Tuxedo InfinityBook 14 Gen8):

```
| lsmod | rg tuxedo
tuxedo_nb02_nvidia_power_ctrl    12288  0
tuxedo_io              24576  1
tuxedo_keyboard       106496  4 tuxedo_io,uniwill_wmi,clevo_wmi,tuxedo_nb02_nvidia_power_ctrl
tuxedo_compatibility_check    12288  1 tuxedo_keyboard
led_class_multicolor    16384  1 tuxedo_keyboard
battery                28672  2 asus_wmi,tuxedo_keyboard
sparse_keymap          12288  3 intel_hid,asus_wmi,tuxedo_keyboard
led_class              20480  7 snd_hda_codec_generic,videodev,input_leds,iwlmvm,asus_wmi,tuxedo_keyboard,led_class_multicolor
```

And testing tuxedo-rs

```
| systemctl status tailord.service
● tailord.service - Tuxedo Tailor hardware control service
     Loaded: loaded (/etc/systemd/system/tailord.service; enabled; preset: ignored)
     Active: active (running) since Fri 2024-10-18 02:13:59 CEST; 1min 27s ago
 Invocation: ab708c3e7e314e99a79592f56570900b
   Main PID: 1184 (tailord)
         IP: 0B in, 0B out
         IO: 10.9M read, 0B written
      Tasks: 2 (limit: 76804)
     Memory: 6.6M (peak: 7.3M)
        CPU: 294ms
     CGroup: /system.slice/tailord.service
             └─1184 /nix/store/4lnjd6v4gj1wz5idc8g0wwcajq287hqx-tuxedo-rs-0.3.1/bin/tailord

Okt 18 02:13:59 cassis systemd[1]: Starting Tuxedo Tailor hardware control service...
Okt 18 02:13:59 cassis tailord[1184]:  INFO start_runtime: tailord: Starting tailord
Okt 18 02:13:59 cassis tailord[1184]:  INFO start_runtime: tailord::profiles: Loaded profile at `/etc/tailord/active_profile.json`: ProfileInfo { fans: ["default"], leds: [], performance_profile: None }
Okt 18 02:13:59 cassis tailord[1184]:  INFO start_runtime: tailord: Connected to Tuxedo ioctl interface with version 0.3.9
Okt 18 02:13:59 cassis tailord[1184]:  INFO start_runtime: tailord: Tailord started
Okt 18 02:13:59 cassis tailord[1184]:  INFO tailord::suspend: Setting up suspend service
Okt 18 02:13:59 cassis systemd[1]: Started Tuxedo Tailor hardware control service.
Okt 18 02:14:15 cassis tailord[1184]: ERROR tailord::fancontrol: Failed reading the current temperature: `Device not available`
```
