From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: add allowLocalConnections option
Date: Tue, 08 Oct 2024 09:26:32 +0000
Message-ID: <347209.rc1791532364@nixpkgs.nixlore.dev>
In-Reply-To: <347209.patch.cd8540da5589@nixpkgs.nixlore.dev>
References: <347209@nixpkgs.nixlore.dev> <347209.patch.cd8540da5589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347209#discussion_r1791532364
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
> @@ -222,6 +228,13 @@ in
> [...]
> +            ${lib.optionalString (cfg.allowLocalConnections) ''
> +            sed -i 's/"allowPrivateIPAddress": false/"allowPrivateIPAddress": true/' /run/onlyoffice/config/default.json
> +            sed -i 's/"allowMetaIPAddress": false/"allowMetaIPAddress": true/' /run/onlyoffice/config/default.json
> +            ''}
> +
> +
>              # Allow members of the onlyoffice group to serve files under /var/lib/onlyoffice/documentserver/App_Data
>              chmod g+x /var/lib/onlyoffice/documentserver

I imagine we want to do the following:

- add a freeform json type option
- use pkgs.writeJSON on it
- merge it into the default.json in line 263

Can you do that? Thanks!
