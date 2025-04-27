From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Sun, 27 Apr 2025 22:16:42 +0000
Message-ID: <329496.c2833665394@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#issuecomment-2833665394
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i got sway booted for the first time successfully with the following config:

```
  services.displayManager.lemurs = {
    enable = true;
    settings.environment_switcher.include_tty_shell = true;
  };
  services.seatd.enable = true;
  environment.etc."lemurs/wayland/sway" = {
    enable = true;
    mode = "0755";
    text = ''
      #! /bin/sh
      exec ${lib.getExe pkgs.sway}
    '';
  };
  programs.sway.enable = true;
```

the `seatd` is weird to me, but the rest looks "fine".
