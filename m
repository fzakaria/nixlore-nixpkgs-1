From: "lasandell" <lasandell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module Request: nixos/direwolf
Date: Tue, 04 Mar 2025 16:30:20 +0000
Message-ID: <386286.c2698253909@nixpkgs.nixlore.dev>
In-Reply-To: <386286@nixpkgs.nixlore.dev>
References: <386286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386286#issuecomment-2698253909
X-GitHub-Login: lasandell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's also the issue of people wanting to run multiple instances of direwolf for more than one radio or different baud rates. 

Here's a sample of running direwolf as a systemd user service I just cooked up for my own nixos config. It starts in the desktop session (GNOME in my case) if the user has a `~/direwolf.config`. 

```nix
systemd.user.services.direwolf = {
  wantedBy = [ "graphical-session.target" ];
  after = [ "graphical-session.target"];
  bindsTo = [ "graphical-session.target" ];

  unitConfig = {
    ConditionPathExists = "%h/direwolf.conf";
  };

  serviceConfig = {
    Type = "simple";
    ExecStart = "${pkgs.direwolf}/bin/direwolf -c %h/direwolf.conf";
    Restart = "always";
  };
};
```
