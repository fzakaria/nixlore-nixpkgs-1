From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: add allowLocalConnections option
Date: Tue, 08 Oct 2024 09:25:10 +0000
Message-ID: <347209.rc1791530071@nixpkgs.nixlore.dev>
In-Reply-To: <347209.patch.cd8540da5589@nixpkgs.nixlore.dev>
References: <347209@nixpkgs.nixlore.dev> <347209.patch.cd8540da5589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347209#discussion_r1791530071
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
> @@ -222,6 +228,13 @@ in
> [...]
>  
> +            #Allow LAN-range IPs if set true
> +            ${lib.optionalString (cfg.allowLocalConnections) ''
> +            sed -i 's/"allowPrivateIPAddress": false/"allowPrivateIPAddress": true/' /run/onlyoffice/config/default.json
> +            sed -i 's/"allowMetaIPAddress": false/"allowMetaIPAddress": true/' /run/onlyoffice/config/default.json
> +            ''}
> +
> +

We don't want to use sed here if we have jq below.
