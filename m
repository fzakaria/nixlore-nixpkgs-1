From: "Kernald" <Kernald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `xdg-desktop-portal.service` started without required environment variables on login
Date: Mon, 16 Mar 2026 07:14:03 +0000
Message-ID: <279434.c4065585702@nixpkgs.nixlore.dev>
In-Reply-To: <279434@nixpkgs.nixlore.dev>
References: <279434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/279434#issuecomment-4065585702
X-GitHub-Login: Kernald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a way to automatically restart that service after a session starts:

```
  systemd.user.services.xdg-desktop-portal-restart = {
    description = "Restart xdg-desktop-portal after graphical session";
    wantedBy = [ "graphical-session.target" ];
    after = [ "graphical-session.target" "xdg-desktop-portal.service" ];
    serviceConfig = {
      Type = "oneshot";
      ExecStart = "${pkgs.systemd}/bin/systemctl --user restart xdg-desktop-portal.service";
    };
  };
```
