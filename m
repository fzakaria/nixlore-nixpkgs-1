From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/postgresql: incompatible with tablespace usage
Date: Mon, 31 Mar 2025 22:28:05 +0000
Message-ID: <395029.c2767558323@nixpkgs.nixlore.dev>
In-Reply-To: <395029@nixpkgs.nixlore.dev>
References: <395029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/395029#issuecomment-2767558323
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that the right way to address this will be to introduce a `services.postgresql.extraTablespaces :: List String` option. These would be added to `systemd.services.postgresql.serviceConfig.ReadWritePaths` and `systemd.services.postgresql.unitConfig.RequiresMountsFor`.
