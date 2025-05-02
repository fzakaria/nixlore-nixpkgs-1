From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] netbird: rework server and include new component
Date: Fri, 02 May 2025 17:05:02 +0000
Message-ID: <354032.c2847699888@nixpkgs.nixlore.dev>
In-Reply-To: <354032@nixpkgs.nixlore.dev>
References: <354032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354032#issuecomment-2847699888
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I've set it up now and it works, but I have two comments:

1. There should be an easy way to use the same nginx to host the dashboard and for the proxy module. Currently this is prevented by the proxy module wanting to forward to another address. It could be fixed by making the dashboard proxyPass conditional on `cfg.domain != config.services.netbird.dashboard.domain`. I used this as a workaround:
```nix
services.nginx.virtualHosts."${NETBIRD_DOMAIN}" = {
  locations."/" = lib.mkForce {
    root = config.services.netbird.server.dashboard.finalDrv;
    tryFiles = "$uri $uri.html $uri/ =404";
  };
};
```

2. The dashboard is a bit out of date, the newest version is 2.11.0

Let's see if this fixes my issues with the vpn disconnecting and not reconnecting
