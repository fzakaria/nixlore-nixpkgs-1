From: "IncredibleLaser" <IncredibleLaser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DynamicUser services can not access dbus since systemd 255
Date: Wed, 20 Aug 2025 07:22:21 +0000
Message-ID: <297756.c3204541761@nixpkgs.nixlore.dev>
In-Reply-To: <297756@nixpkgs.nixlore.dev>
References: <297756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/297756#issuecomment-3204541761
X-GitHub-Login: IncredibleLaser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this issue can be closed:

```
nix-repl> nixosConfigurations.powerbox.config.services.dbus.implementation
"dbus"
```

Running the problematic command on this system:

```
$ init --version
systemd 257 (257.6)
$ doas systemd-run -p DynamicUser=1 --collect --pty systemctl is-system-running
Running as unit: run-p38531-i38532.service
Press ^] three times within 1s to disconnect TTY.
running
```
