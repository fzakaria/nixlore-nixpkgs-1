From: "ThinkChaos" <ThinkChaos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {apache,caddy,nginx}: not "before" ACME certs using DNS validation
Date: Mon, 26 Aug 2024 23:57:05 +0000
Message-ID: <336412.c2311310474@nixpkgs.nixlore.dev>
In-Reply-To: <336412@nixpkgs.nixlore.dev>
References: <336412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336412#issuecomment-2311310474
X-GitHub-Login: ThinkChaos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed another slightly-related commit to change how the web-servers assert they have access to the ACME certs: use the Systemd service user and groups instead of just the `cfg.user` and `cfg.group`.
That allows having, for instance, a group per cert so they can be handed out individually via `systemd.services.<name>.serviceConfig.SupplementaryGroups` and to multiple services.
