From: "frederictobiasc" <frederictobiasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] frigate: coral tpu support, audio model, nvidia ffmpeg hwaccel, other fixes
Date: Fri, 22 Nov 2024 14:31:34 +0000
Message-ID: <357717.c2493897260@nixpkgs.nixlore.dev>
In-Reply-To: <357717@nixpkgs.nixlore.dev>
References: <357717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357717#issuecomment-2493897260
X-GitHub-Login: frederictobiasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I tested it with my Coral USB and that works fine with the latest changes, gorgeous!

However regarding hardware-acceleration and vaapi: This does not work work with only setting:

```
  services.frigate = {
    enable = true;
    hostname = "video.ntr.li";
    vaapiDriver = "iHD";
    settings = {
      ffmpeg = {
        hwaccel_args = "preset-vaapi";
      };
      ... 
  };
};

```

It produces the following error in the logs:

```
Nov 22 15:14:11 chimaera systemd[1]: Starting frigate.service...
Nov 22 15:14:11 chimaera systemd[1]: Started frigate.service.
Nov 22 15:14:13 chimaera frigate[939]: 2024-11-22 15:14:13.717343: I tensorflow/core/platform/cpu_feature_guard.cc:210] This TensorFlow binary is optimized to use available CPU instructions in performance-critical operations.
Nov 22 15:14:13 chimaera frigate[939]: To enable the following instructions: AVX2 FMA, in other operations, rebuild TensorFlow with the appropriate compiler flags.
Nov 22 15:14:19 chimaera frigate[939]: /nix/store/gpi5gs01gq9bmrh469dbbk5z57vzx9aq-frigate-0.14.1/lib/python3.12/site-packages/frigate/util/services.py:299: SyntaxWarning: invalid escape sequence '\d'
Nov 22 15:14:19 chimaera frigate[939]:   for result in re.findall('"Video/\d":{[a-z":\d.,%]+}', reading):
Nov 22 15:14:21 chimaera frigate[2218]: [2024-11-22 15:14:21] frigate.app                    INFO    : Starting Frigate (0.14.1)
Nov 22 15:14:21 chimaera frigate[2218]: [2024-11-22 15:14:21] frigate.app                    INFO    : Creating directory: /var/cache/frigate/model_cache
Nov 22 15:14:21 chimaera frigate[2218]: [2024-11-22 15:14:21] frigate.util.config            INFO    : Checking if frigate config needs migration...
Nov 22 15:14:21 chimaera frigate[2218]: [2024-11-22 15:14:21] frigate.util.config            ERROR   : Config file is read-only, unable to migrate config file.
Nov 22 15:14:27 chimaera frigate[2218]: [2024-11-22 15:14:27] peewee_migrate.logs            INFO    : Starting migrations
Nov 22 15:14:27 chimaera frigate[2218]: [2024-11-22 15:14:27] peewee_migrate.logs            INFO    : There is nothing to migrate
Nov 22 15:14:27 chimaera frigate[2218]: [2024-11-22 15:14:27] frigate.app                    INFO    : Recording process started: 2472
Nov 22 15:14:27 chimaera frigate[2218]: [2024-11-22 15:14:27] frigate.app                    INFO    : Recording process started: 2481
Nov 22 15:14:27 chimaera frigate[2218]: [2024-11-22 15:14:27] detector.coral                 INFO    : Starting detection process: 2503
Nov 22 15:14:27 chimaera frigate[2218]: [2024-11-22 15:14:27] frigate.detectors.plugins.edgetpu_tfl INFO    : Attempting to load TPU as usb
Nov 22 15:14:27 chimaera frigate[2218]: [2024-11-22 15:14:27] frigate.app                    INFO    : Output process started: 2505
Nov 22 15:14:27 chimaera frigate[2218]: [2024-11-22 15:14:27] frigate.app                    INFO    : Camera processor started for dahua: 2517
Nov 22 15:14:27 chimaera frigate[2218]: [2024-11-22 15:14:27] frigate.app                    INFO    : Capture process started for dahua: 2523
Nov 22 15:14:27 chimaera frigate[2218]: [2024-11-22 15:14:27] frigate.output.birdseye        WARNING : Unable to read Frigate logo
Nov 22 15:14:30 chimaera frigate[2503]: INFO: Created TensorFlow Lite XNNPACK delegate for CPU.
Nov 22 15:14:30 chimaera frigate[2218]: [2024-11-22 15:14:30] frigate.detectors.plugins.edgetpu_tfl INFO    : TPU found
Nov 22 15:14:32 chimaera frigate[2218]: [2024-11-22 15:14:32] frigate.video                  ERROR   : dahua: Unable to read frames from ffmpeg process.
Nov 22 15:14:32 chimaera frigate[2218]: [2024-11-22 15:14:32] frigate.video                  ERROR   : dahua: ffmpeg process is not running. exiting capture thread...
Nov 22 15:14:47 chimaera frigate[2218]: [2024-11-22 15:14:47] watchdog.dahua                 ERROR   : Ffmpeg process crashed unexpectedly for dahua.
Nov 22 15:14:47 chimaera frigate[2218]: [2024-11-22 15:14:47] watchdog.dahua                 ERROR   : The following ffmpeg logs include the last 100 lines prior to exit.
Nov 22 15:14:47 chimaera frigate[2218]: [2024-11-22 15:14:47] ffmpeg.dahua.detect            ERROR   : [AVHWDeviceContext @ 0x26586840] Failed to initialise VAAPI connection: -1 (unknown libva error).
Nov 22 15:14:47 chimaera frigate[2218]: [2024-11-22 15:14:47] ffmpeg.dahua.detect            ERROR   : Device creation failed: -5.
Nov 22 15:14:47 chimaera frigate[2218]: [2024-11-22 15:14:47] ffmpeg.dahua.detect            ERROR   : [vist#0:0/h264 @ 0x2677a440] [dec:h264 @ 0x2677a5c0] No device available for decoder: device type vaapi needed for codec h264.
Nov 22 15:14:47 chimaera frigate[2218]: [2024-11-22 15:14:47] ffmpeg.dahua.detect            ERROR   : [vist#0:0/h264 @ 0x2677a440] [dec:h264 @ 0x2677a5c0] Hardware device setup failed for decoder: Input/output error
Nov 22 15:14:47 chimaera frigate[2218]: [2024-11-22 15:14:47] ffmpeg.dahua.detect            ERROR   : Error opening output file pipe:.
Nov 22 15:14:47 chimaera frigate[2218]: [2024-11-22 15:14:47] ffmpeg.dahua.detect            ERROR   : Error opening output files: Input/output error
```


In order to make it work with vaapi, I needed to configure additionally 

```
  hardware.graphics = {
    enable = true;

    extraPackages = with pkgs; [ intel-media-driver ];
  };
```

Maybe we can have  some warning to reduce pain? 

I think it's the same situation for activating edgetpu in frigate and setting 

```
hardware.coral.(usb/pcie).enable = true;
```

What do you think?
