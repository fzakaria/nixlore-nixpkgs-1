From: "unode" <unode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us-6.2.0.1855 fails to display "Schedule" window and sidebar stuck "Loading sidebar"
Date: Mon, 30 Sep 2024 20:45:12 +0000
Message-ID: <344931.c2384113644@nixpkgs.nixlore.dev>
In-Reply-To: <344931@nixpkgs.nixlore.dev>
References: <344931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344931#issuecomment-2384113644
X-GitHub-Login: unode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't replicate the screen sharing issue with `6.2.2 (2028)` but I have:
```
    pipewire = {
      enable = true;
      alsa.enable = true;
      alsa.support32Bit = true;
      pulse.enable = true;
      jack.enable = true;
      extraConfig.pipewire = {
        "01-properties" = {
          "context.properties" = {
            "link.max-buffers" = 16;  # version < 3 clients can't handle more than this
            "log.level"        = 2;   # https://docs.pipewire.org/page_daemon.html
            "module.x11.bell"  = false;
          };
        };
      };
    };
```
in my system config.

Thanks for PR link.
