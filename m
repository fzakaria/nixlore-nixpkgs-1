From: "hughobrien" <hughobrien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcci-driver: patch to support linux 6.8
Date: Wed, 27 Mar 2024 02:33:30 +0000
Message-ID: <297430.c2021808972@nixpkgs.nixlore.dev>
In-Reply-To: <297430@nixpkgs.nixlore.dev>
References: <297430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297430#issuecomment-2021808972
X-GitHub-Login: hughobrien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ElvishJerricco yes I did already have the `new_device` workaround in my config

```
      systemd.services.ddcci = {
        serviceConfig.Type = "oneshot";
        script = ''
          sleep 20
          echo 'ddcci 0x37' > /sys/bus/i2c/devices/i2c-15/new_device
        '';
      };   
```
It's not pretty
