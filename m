From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wyoming-satellite: init at 1.2.0
Date: Fri, 29 Mar 2024 01:44:19 +0000
Message-ID: <277407.c2026454092@nixpkgs.nixlore.dev>
In-Reply-To: <277407@nixpkgs.nixlore.dev>
References: <277407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277407#issuecomment-2026454092
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested using the following config:

```nix
{
  services.wyoming.satellite = {
    enable = true;
    user = "hexa"; # runs as my user, because that is were my pipewire session runs
    group = "users";
    sounds = {
      awake = "/etc/nixos/start_of_input.wav";
      done = "/etc/nixos/end_of_input.wav";
    };
  };
```
