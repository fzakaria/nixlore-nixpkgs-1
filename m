From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kew: 1.5.2 -> 3.0.0
Date: Tue, 29 Oct 2024 12:04:59 +0000
Message-ID: <351641.c2444024544@nixpkgs.nixlore.dev>
In-Reply-To: <351641@nixpkgs.nixlore.dev>
References: <351641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351641#issuecomment-2444024544
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thats, kinda odd, the only difference in our audio configs is that you disable alsa with `sound.enable` and don't have jack support enabled in pipewire. Probably report to upstream?

```nix
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    jack.enable = true;
  };
```
