From: "asarra" <asarra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-desktop login is broken
Date: Wed, 12 Aug 2026 17:55:30 +0000
Message-ID: <344911.c5270545243@nixpkgs.nixlore.dev>
In-Reply-To: <344911@nixpkgs.nixlore.dev>
References: <344911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344911#issuecomment-5270545243
X-GitHub-Login: asarra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I found the solution to my problem.
> > I set the xdg's mime with a systemd user script to chromium browser. Discord used to hijack http and https mimes. Now I can open any website links without issues from any application.
> 
> Could you post your solution here? Would love to have a workaround for this....

Hey, sorry for the late reply.
Idk if you found a fix already but I looked at my old config files and found the fix. Here it is:

```
let
  mkUserSimple = { description, exec, timeout ? 10 }: { # Helper template
    description = description; # Manual: https://www.freedesktop.org/software/systemd/man/latest/systemd.service.html
    wantedBy = [ "graphical-session.target" ];
    wants    = [ "graphical-session.target" ];
    after    = [ "graphical-session.target" ];
    serviceConfig = {
      Type = "simple";
      ExecStart = exec;
      Restart = "on-failure";
      RestartSec = 1;
      TimeoutStopSec = timeout;
    };
  };
in {
  systemd = {
    user.services = {
      xdg-browser-mime-fix = mkUserSimple { # doing it declaratively in xdg.mime didn't work. Btw. open the browser before clicking links in apps -> you will see everything clear
        description = "Discord GitHub fix (Discord used to override the mime)";
        exec = "${pkgs.xdg-utils}/bin/xdg-mime default chromium.desktop x-scheme-handler/http && ${pkgs.xdg-utils}/bin/xdg-mime default chromium.desktop x-scheme-handler/https";
      };
    };
  };
}
```
