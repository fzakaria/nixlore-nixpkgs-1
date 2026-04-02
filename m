From: "louwers" <louwers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Awatcher not automatically detected by activitywatch
Date: Thu, 02 Apr 2026 11:09:46 +0000
Message-ID: <348454.c4176604685@nixpkgs.nixlore.dev>
In-Reply-To: <348454@nixpkgs.nixlore.dev>
References: <348454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/348454#issuecomment-4176604685
X-GitHub-Login: louwers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `services.activitywatch` no longer exists as a service...

@mmuffins Do you still use this? What is your current setup?

Also, not stale.

This seems to work:

```nix
  systemd.user.services.activitywatch = {
    description = "ActivityWatch server";
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" ];
    serviceConfig = {
      ExecStart = "${pkgs.aw-server-rust}/bin/aw-server";
      Restart = "on-failure";
      RestartSec = 5;
    };
  };

  systemd.user.services.aw-awatcher = {
    description = "AWatcher - Wayland-compatible ActivityWatch watcher";
    wantedBy = [ "graphical-session.target" ];
    after = [
      "activitywatch.service"
      "graphical-session.target"
    ];
    requires = [ "activitywatch.service" ];
    serviceConfig = {
      ExecStart = "${pkgs.awatcher}/bin/awatcher --idle-timeout 180 --poll-time-idle 10 --poll-time-window 5";
      Restart = "on-failure";
      RestartSec = 5;
      # Wait a bit for ActivityWatch server to be ready
      ExecStartPre = "${pkgs.coreutils}/bin/sleep 5";
    };
  };
```
