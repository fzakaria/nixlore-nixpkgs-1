From: "gtebbutt" <gtebbutt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia open: driver won't start after update `570.124.04`
Date: Thu, 20 Mar 2025 23:54:09 +0000
Message-ID: <387592.c2741906071@nixpkgs.nixlore.dev>
In-Reply-To: <387592@nixpkgs.nixlore.dev>
References: <387592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387592#issuecomment-2741906071
X-GitHub-Login: gtebbutt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also now working on `570.133.07`, but I did initially need to set 

```
services.xserver.resolutions = [
    {
      x = 1024;
      y = 786;
    }
  ];
```

in order to get any display output. Changing it to 1920x1080 after gnome had loaded was then fine, but trying 4K hard crashed the system (couldn't even SSH in to reboot, needed to physically power off). That last issue could plausibly be a flaky HDMI cable given that it's now stable at 1080p with the new driver, where previously I wasn't able to get a display output at all.
