From: "kozm9000" <kozm9000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications (gnome related possibly) don't work after update
Date: Wed, 06 Nov 2024 20:45:44 +0000
Message-ID: <353990.c2460744879@nixpkgs.nixlore.dev>
In-Reply-To: <353990@nixpkgs.nixlore.dev>
References: <353990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/353990#issuecomment-2460744879
X-GitHub-Login: kozm9000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Greetings!
Experiencing the same behaviour. Can confirm - works with GSK_RENDERER=gl

**Additional context**
```
nautilus             
** Message: 23:37:57.483: Connecting to org.freedesktop.Tracker3.Miner.Files
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:763: FINISHME: support YUV colorspace with DRM format modifiers
MESA-INTEL: warning: ../src/intel/vulkan/anv_formats.c:794: FINISHME: support more multi-planar formats with DRM modifiers
Gdk-Message: 23:37:57.833: Error 71 (Protocol error) dispatching to Wayland display.

nautilus --version

GNOME nautilus 47.0
```

**Metadata**
>     "type": "OS",
>     "result": {
>       "buildID": "24.11pre703931.4aa36568d413",
>       "name": "NixOS",
>       "version": "24.11 (Vicuna)",
>       "versionID": "24.11"
>     }
>     "type": "Kernel",
>     "result": {
>       "architecture": "x86_64",
>       "name": "Linux",
>       "release": "6.6.59",
>       "version": "#1-NixOS SMP PREEMPT_DYNAMIC Fri Nov  1 00:58:34 UTC 2024",
>       "displayVersion": "",
>       "pageSize": 4096
>     }
>     "type": "Display",
>     "result": 
>       {
>         "platformApi": "wayland-global"
>       },
>     "type": "WM",
>     "result": {
>       "processName": "gnome-shell",
>       "prettyName": "Mutter",
>       "protocolName": "Wayland",
>     }
>     "type": "GPU",
>     "result": 
>       {
>         "driver": "nvidia (proprietary) 560.35.03",
>         "name": "GeForce GTX 1050 Ti Mobile",
>         "type": "Unknown",
>         "vendor": "NVIDIA",
>         "platformApi": "DRM (card2)",
>       },
>         "driver": "i915",
>         "name": "UHD Graphics 630",
>         "type": "Integrated",
>         "vendor": "Intel",
>         "platformApi": "DRM (card1)",
>       }
>     ]

P.S. for those who want to run it detached before it is fixed 
```
screen -dmS nautilus bash -c 'GSK_RENDERER=gl nautilus'
```
or
```
GSK_RENDERER=gl nohup nautilus > /dev/null 2>&1
```
