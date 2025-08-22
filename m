From: "non-bin" <non-bin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/onlyoffice: web access leads to welcome 404
Date: Fri, 22 Aug 2025 01:09:23 +0000
Message-ID: <401690.c3212617194@nixpkgs.nixlore.dev>
In-Reply-To: <401690@nixpkgs.nixlore.dev>
References: <401690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/401690#issuecomment-3212617194
X-GitHub-Login: non-bin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the collision is caused by them both trying to set `services.nginx.virtualHosts.${cfg.hostName}`
https://github.com/NixOS/nixpkgs/blob/1a29a2f41e34a042058ef007d0c5e4eb0335c888/nixos/modules/services/web-apps/onlyoffice.nix#L107
https://github.com/NixOS/nixpkgs/blob/1a29a2f41e34a042058ef007d0c5e4eb0335c888/nixos/modules/services/web-apps/nextcloud.nix#L1434

setting `services.onlyoffice.hostname = "sonethingrandom";` fixes the collision. How is this usually handled? I can't imagine this is the first time two packages have wanted to use nginx at the same time
