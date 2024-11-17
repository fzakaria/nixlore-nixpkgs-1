From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Sun, 17 Nov 2024 04:54:34 +0000
Message-ID: <354032.c2480925927@nixpkgs.nixlore.dev>
In-Reply-To: <354032@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#issuecomment-2480925927
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fellow user of Kanidm/Netbird here. Can confirm that the server is non functional at the moment, again due to clashing ports. ~~For now I'm going to have to override the signal/mgmt metrics port manually (by editing the systemd service), since there's currently no extraArgs setting or the like for the netbird components~~.
Edit: Turns out there's an `extraOptions` for the management server, but not the signal server. I fixed the port clash by adding
```nix
services.netbird.server.management.extraOptions = [ "--metrics-port=9091" ];
```
to my configuration.

...Is it worth creating a separate PR to fix ~~that~~ the port clash in the meantime?

Also please let me know if I can help with testing in any way.
