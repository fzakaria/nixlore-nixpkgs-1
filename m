From: "mmuffins" <mmuffins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awatcher not automatically detected by activitywatch
Date: Sat, 01 Feb 2025 21:07:13 +0000
Message-ID: <348454.c2629114389@nixpkgs.nixlore.dev>
In-Reply-To: <348454@nixpkgs.nixlore.dev>
References: <348454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348454#issuecomment-2629114389
X-GitHub-Login: mmuffins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had serious issues trying to get aw-qt to work with awatcher. It worked kind of, but was not persistent. Whenever I rebuilt my system tracking worked fine until the next restart. aw-qt never actually picked up awatcher, so I'm not really sure if it worked because, or despite of it.
I ultimately ended up ditching aw-qt and running both activitywatch as well as awatcher as services:
```
{ inputs, config, pkgs, lib, ...}:
{
  services.activitywatch = {
    enable = true;
    # extraOptions = [];
    # settings = {};
    watchers = {
      #  wayland compatible watcher, replaces aw-watcher-afk and aw-watcher-window
      aw-awatcher = {
        package = pkgs.awatcher;
        executable = "awatcher";
        settings = {
          idle-timeout-seconds = 180;
          poll-time-idle-seconds = 10;
          poll-time-window-seconds = 5;
        };
      };
    };
  }; 

  systemd.user.services.aw-awatcher = {
    Unit = {
      Description = "AWatcher";
      Requires = [ "activitywatch.service" ];
      After = [ "activitywatch.service" "graphical-session.target" ];
    };
    Service = {
      ExecStart = lib.getExe pkgs.awatcher;
      Restart = "on-failure";
      Type = "simple";
      TimeoutStartSec = 120;
      ExecStartPre = "/run/current-system/sw/bin/sleep 5";
    };
    Install = {
      WantedBy = [ "graphical-session.target" ];
    };
  };
}
```

This config persists between restarts and works with wayland, at least on kde, I haven't tested it with other environments. Only downside is that you don't have the desktop icon, which I kind of don't really mind because I want aw to run constantly anyway.
