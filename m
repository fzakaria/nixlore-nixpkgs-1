From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sunshine: init
Date: Sun, 31 Mar 2024 03:46:42 +0000
Message-ID: <294641.c2028543689@nixpkgs.nixlore.dev>
In-Reply-To: <294641@nixpkgs.nixlore.dev>
References: <294641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/294641#issuecomment-2028543689
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you!
Using the override did compile some cuda things which means it might be working, however since yesterday, the service won't see my GPU at all, no matter what I do.

Perhaps yesterday I spoke too soon and maybe I still had the manually started instance? Who knows. Maybe you can give me some pointers.

Basically it does not see the gpu, this is what the logs look like:
```
[2024:03:31:04:35:53]: Info: Trying encoder [nvenc]
[2024:03:31:04:35:53]: Info: Screencasting with KMS
[2024:03:31:04:35:53]: Info: /dev/dri/card0 -> simpledrm
[2024:03:31:04:35:53]: Warning: No render device name for: /dev/dri/card0
[2024:03:31:04:35:53]: Info: /dev/dri/card1 -> nvidia-drm
[2024:03:31:04:35:53]: Error: Couldn't find monitor [1]
[2024:03:31:04:35:53]: Info: /dev/dri/card0 -> simpledrm
[2024:03:31:04:35:53]: Warning: No render device name for: /dev/dri/card0
[2024:03:31:04:35:53]: Info: /dev/dri/card1 -> nvidia-drm
[2024:03:31:04:35:53]: Error: Couldn't find monitor [1]
[2024:03:31:04:35:53]: Info: Screencasting with KMS
[2024:03:31:04:35:53]: Info: /dev/dri/card0 -> simpledrm
[2024:03:31:04:35:53]: Warning: No render device name for: /dev/dri/card0
[2024:03:31:04:35:53]: Info: /dev/dri/card1 -> nvidia-drm
[2024:03:31:04:35:53]: Error: Couldn't find monitor [1]
[2024:03:31:04:35:53]: Info: /dev/dri/card0 -> simpledrm
[2024:03:31:04:35:53]: Warning: No render device name for: /dev/dri/card0
[2024:03:31:04:35:53]: Info: /dev/dri/card1 -> nvidia-drm
[2024:03:31:04:35:53]: Error: Couldn't find monitor [1]
[2024:03:31:04:35:54]: Info: Encoder [nvenc] failed
[2024:03:31:04:35:54]: Info: Trying encoder [vaapi]
[2024:03:31:04:35:54]: Info: Screencasting with KMS
[2024:03:31:04:35:54]: Info: /dev/dri/card0 -> simpledrm
[2024:03:31:04:35:54]: Warning: No render device name for: /dev/dri/card0
[2024:03:31:04:35:54]: Info: /dev/dri/card1 -> nvidia-drm
[2024:03:31:04:35:54]: Error: Couldn't find monitor [1]
[2024:03:31:04:35:54]: Info: /dev/dri/card0 -> simpledrm
[2024:03:31:04:35:54]: Warning: No render device name for: /dev/dri/card0
[2024:03:31:04:35:54]: Info: /dev/dri/card1 -> nvidia-drm
[2024:03:31:04:35:54]: Error: Couldn't find monitor [1]
[2024:03:31:04:35:54]: Info: Screencasting with KMS
[2024:03:31:04:35:54]: Info: /dev/dri/card0 -> simpledrm
[2024:03:31:04:35:54]: Warning: No render device name for: /dev/dri/card0
[2024:03:31:04:35:54]: Info: /dev/dri/card1 -> nvidia-drm
[2024:03:31:04:35:54]: Error: Couldn't find monitor [1]
[2024:03:31:04:35:54]: Info: /dev/dri/card0 -> simpledrm
[2024:03:31:04:35:54]: Warning: No render device name for: /dev/dri/card0
[2024:03:31:04:35:54]: Info: /dev/dri/card1 -> nvidia-drm
[2024:03:31:04:35:54]: Error: Couldn't find monitor [1]
[2024:03:31:04:35:54]: Info: Encoder [vaapi] failed
[2024:03:31:04:35:54]: Info: Trying encoder [software]
[2024:03:31:04:35:54]: Info: Screencasting with KMS
[2024:03:31:04:35:54]: Info: /dev/dri/card0 -> simpledrm
[2024:03:31:04:35:54]: Warning: No render device name for: /dev/dri/card0
[2024:03:31:04:35:54]: Info: /dev/dri/card1 -> nvidia-drm
[2024:03:31:04:35:54]: Error: Couldn't find monitor [1]
[2024:03:31:04:35:54]: Info: Screencasting with KMS
[2024:03:31:04:35:54]: Info: /dev/dri/card0 -> simpledrm
[2024:03:31:04:35:54]: Warning: No render device name for: /dev/dri/card0
[2024:03:31:04:35:54]: Info: /dev/dri/card1 -> nvidia-drm
[2024:03:31:04:35:54]: Error: Couldn't find monitor [1]
[2024:03:31:04:35:54]: Info: Encoder [software] failed
[2024:03:31:04:35:54]: Fatal: Unable to find display or encoder during startup.
[2024:03:31:04:35:54]: Fatal: Please ensure your manually chosen GPU and monitor are connected and powered on.
```

Now I know that sunshine in the config tells you how to find the GPU, and when I run those commands, I can see mine at `/dev/dri/renderD128` which is the default location, so it should be fine.
Part of the logs, when it starts up, shows my monitors so that should also be fine:
```
[2024:03:31:04:25:05]: Info: Detecting monitors
[2024:03:31:04:25:05]: Info: Detected monitor 0: HDMI-0, connected: true
[2024:03:31:04:25:05]: Info: Detected monitor 1: DP-0, connected: true
[2024:03:31:04:25:05]: Info: Detected monitor 2: DP-1, connected: false
[2024:03:31:04:25:05]: Info: Detected monitor 3: DP-2, connected: false
[2024:03:31:04:25:05]: Info: Detected monitor 4: DP-3, connected: true
[2024:03:31:04:25:05]: Info: Detected monitor 5: DP-4, connected: false
[2024:03:31:04:25:05]: Info: Detected monitor 6: DP-5, connected: false
```

I wonder if perhaps this is some sort of issue with permissions? At least back when I was running sunshine myself from the command line, not as a service, it would give me similar errors when I would run it under my user, instead of root, or using `sudo`. Would that be something we need to add to the service or is that some configuration error on my end.

The current config I use for this service is:
```nix
services = {
  sunshine = {
    enable = true;
    package = pkgs.sunshine.override { cudaSupport = true; };
    openFirewall = true;
    capSysAdmin = true;
  };
};
 ```
 
I tried without `capSysAdmin` too, but it does not seem to work either, so that is not the issue.
 
 Thank you again for the help!
