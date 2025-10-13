From: "sdht0" <sdht0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/spice-vdagent: init
Date: Mon, 13 Oct 2025 19:21:37 +0000
Message-ID: <266080.c3398768182@nixpkgs.nixlore.dev>
In-Reply-To: <266080@nixpkgs.nixlore.dev>
References: <266080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266080#issuecomment-3398768182
X-GitHub-Login: sdht0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The following config allows me to automatically start `spice-vdagent` in my user session:
```
services.spice-vdagentd.enable = true;

systemd.user.services.spice-vdagent = {
  description = "spice-vdagent user daemon";
  after = [ "spice-vdagentd.service" "graphical-session.target" ];
  requires = [ "graphical-session.target" ];
  wantedBy = [ "graphical-session.target" ];
  serviceConfig = {
    ExecStart = "${pkgs.spice-vdagent}/bin/spice-vdagent -x";
  };
  unitConfig = {
    ConditionPathExists = "/run/spice-vdagentd/spice-vdagent-sock";
  };
};
```
