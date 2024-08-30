From: "matdibu" <matdibu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vanta-agent: init at 2.9.0
Date: Fri, 30 Aug 2024 09:50:14 +0000
Message-ID: <335132.c2320693899@nixpkgs.nixlore.dev>
In-Reply-To: <335132@nixpkgs.nixlore.dev>
References: <335132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335132#issuecomment-2320693899
X-GitHub-Login: matdibu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@motiejus I got it to run, although it might be ugly and it might not also not follow nix best practices:
https://codeberg.org/mateidibu/nix-config/src/commit/d608447a363ee1a2ad37f3b8948cb72f777c6aff/hosts/x570/vanta

this is the relevant systemd service config:
```nix
systemd.tmpfiles.rules = [
  "d /var/vanta 0755 root root -"
];

systemd.services.vanta-agent = {
  name = "vanta-agent.service";
  description = "Vanta Agent";
  after = [
    "network.service"
    "syslog.service"
  ];
  wantedBy = [ "multi-user.target" ];
  serviceConfig = {
    TimeoutStartSec = "0";
    ExecStart = "/var/vanta/metalauncher";
    Restart = "on-failure";
    StateDirectory = "vanta-agent";
    KillMode = "control-group";
    KillSignal = "SIGTERM";
    WorkingDirectory = "/var/vanta";
    ExecStartPre = [
      "${pkgs.bash}/bin/bash -c 'cp ${cfg.package}/var/vanta/* /var/vanta/'"
    ];
  };
```
