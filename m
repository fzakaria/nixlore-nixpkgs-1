From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Tue, 26 Mar 2024 20:25:00 +0000
Message-ID: <296718.rc1540048503@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1540048503
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/mautrix-meta.nix b/nixos/modules/services/matrix/mautrix-meta.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +          appservice = rec {
> +            database = {
> +              type = "sqlite3-fk-wal";
> +              uri = "file:${fullDataDir}/mautrix-meta.db?_txlock=immediate";
> +            };
> +
> +            hostname = "0.0.0.0";

I would strongly prefer to make this `localhost` by default.

1. It takes explicit action by the user to expose something to the internet.
2. I don't think the bridge actually needs incoming connections anyways. So for the common setup of the homeserver and the appservice on the same system localhost is sufficient.
3. It matches the address in `address`. (Although `address` should probably default to this value much like it uses the port by default).
