From: "edgar-vincent" <edgar-vincent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeezelite service cannot connect to Pulseaudio
Date: Mon, 17 Feb 2025 13:06:20 +0000
Message-ID: <271442.c2663068700@nixpkgs.nixlore.dev>
In-Reply-To: <271442@nixpkgs.nixlore.dev>
References: <271442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/271442#issuecomment-2663068700
X-GitHub-Login: edgar-vincent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You need `hardware.pulseaudio.systemWide' for squeezelite to be able to connect. Please note that this is for the “dedicated squeezelite applicance” use-case and not for use on your normal workstation.

@peterhoeg I've just tried installing NixOS unstable on one of my machines which I'd like to use only as a sound server (for running squeezelite and a ROC receiver, but I'm doing some testing with squeezelite only for now). I'm using this configuration:

```
  services.pulseaudio = {
    enable = true;
    systemWide = true;
  };

  services.squeezelite = {
      enable = true;
      pulseAudio = true;
    };
```

And I still get the following error when I rebuild my configuration:

```
Feb 17 14:02:37 adynamia systemd[1]: Started Software Squeezebox emulator.
Feb 17 14:02:37 adynamia squeezelite-pulse[1734257]: Failed to create secure directory (//.config/pulse): No such file or directory
Feb 17 14:02:37 adynamia squeezelite-pulse[1734257]: Failed to load cookie file from cookie: No such file or directory
Feb 17 14:02:37 adynamia systemd[1]: squeezelite.service: Main process exited, code=exited, status=1/FAILURE
Feb 17 14:02:37 adynamia systemd[1]: squeezelite.service: Failed with result 'exit-code'.
warning: error(s) occurred while switching to the new configuration
```

Is this because the dynamic user which the squeezelite process runs as isn't part of the `pulse-access` group?

Thanks!
