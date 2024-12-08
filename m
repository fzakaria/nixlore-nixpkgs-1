From: "zd4y" <zd4y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation/feature: How to configure GNOME Remote Desktop
Date: Sun, 08 Dec 2024 04:25:03 +0000
Message-ID: <266774.c2525412206@nixpkgs.nixlore.dev>
In-Reply-To: <266774@nixpkgs.nixlore.dev>
References: <266774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/266774#issuecomment-2525412206
X-GitHub-Login: zd4y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, I was also having issues enabling remote desktop, including those certificate errors. Also the remote desktop and remote login settings were not showing up in the settings app.
What worked for me was adding these lines to my configuration:
```nix
systemd.services."gnome-remote-desktop".wantedBy = [ "graphical.target" ];
networking.firewall = {
  allowedTCPPorts = [ 3389 ];
  allowedUDPPorts = [ 3389 ];
};
```
Now I can configure it in the settings app and it works
