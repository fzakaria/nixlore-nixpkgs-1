From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME Settings no longer shows the Remote Desktop settings
Date: Thu, 02 Jan 2025 06:46:32 +0000
Message-ID: <361163.c2567342119@nixpkgs.nixlore.dev>
In-Reply-To: <361163@nixpkgs.nixlore.dev>
References: <361163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361163#issuecomment-2567342119
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, imperative modification of system-wide systemd services will not work on NixOS. In this case, the following NixOS option might help.

```nix
    systemd.services.gnome-remote-desktop = {
      wantedBy = [ "graphical.target" ];
    };
```
