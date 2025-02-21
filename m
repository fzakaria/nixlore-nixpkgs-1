From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lemurs: init
Date: Fri, 21 Feb 2025 19:57:12 +0000
Message-ID: <329496.c2675427142@nixpkgs.nixlore.dev>
In-Reply-To: <329496@nixpkgs.nixlore.dev>
References: <329496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329496#issuecomment-2675427142
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@supermarin so the "start" part is done. I used to test it on my raspberry-pi and it showed up, but sadly login was never perfect. tty works fine.

So everything including and after login, is missing. Feel free to work on it.

For testing I used:
```
  services.lemurs.enable = true;
  environment.etc."lemurs/wayland/sway" = {
    enable = true;
    mode = "0755";
    text = ''
      #! /bin/sh
      exec ${lib.getExe pkgs.sway}
    '';
  };
```
