From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/osquery: fix database_path + logger_path opts per systemd docs
Date: Mon, 03 Mar 2025 17:37:10 +0000
Message-ID: <370003.rc1977916185@nixpkgs.nixlore.dev>
In-Reply-To: <370003.patch.d784db18f2df@nixpkgs.nixlore.dev>
References: <370003@nixpkgs.nixlore.dev> <370003.patch.d784db18f2df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370003#discussion_r1977916185
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/osquery.nix b/nixos/modules/services/monitoring/osquery.nix
> @@ -63,16 +63,16 @@ in
>            freeformType = attrsOf str;
>            options = {
>              database_path = lib.mkOption {
> -              default = "/var/lib/osquery/osquery.db";
> +              default = "osquery/osquery.db";

To avoid a possible breaking change, can we have only update the default value (and the corresponding documentation) like the Caddy service does it for example?

https://github.com/NixOS/nixpkgs/blob/303bd8071377433a2d8f76e684ec773d70c5b642/nixos/modules/services/web-servers/caddy/default.nix#L119-L133

https://github.com/NixOS/nixpkgs/blob/303bd8071377433a2d8f76e684ec773d70c5b642/nixos/modules/services/web-servers/caddy/default.nix#L449
