From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/godns: init module
Date: Thu, 19 Dec 2024 19:14:25 +0000
Message-ID: <348290.r2515978945@nixpkgs.nixlore.dev>
In-Reply-To: <348290@nixpkgs.nixlore.dev>
References: <348290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348290#pullrequestreview-2515978945
X-GitHub-Login: misuzu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM, though running the service as unprivileged user might be a good idea...
Setting `systemd.services.godns.serviceConfig.DynamicUser = true;` should be simple enough, not sure if it will work with your secret management tool though.
There's also `systemd.services.godns.serviceConfig.SupplementaryGroups` for granting group access.
