From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Thu, 28 Mar 2024 20:34:39 +0000
Message-ID: <296718.rc1543616312@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1540048503@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1540048503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1543616312
X-GitHub-Login: Rutherther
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

I agree completely. I was just copying it out from some of the other bridges and stopped thinking about it much. I have changed it to localhost, and also made the default address out of the hostname like you suggested
