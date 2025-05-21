From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Wed, 21 May 2025 15:05:55 +0000
Message-ID: <404891.rc2100535179@nixpkgs.nixlore.dev>
In-Reply-To: <404891.rc2100514301@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.rc2100514301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2100535179
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/opencloud.nix b/nixos/modules/services/web-apps/opencloud.nix
> @@ -0,0 +1,242 @@
> [...]
> +            before = [ "opencloud.service" ];
> +            wantedBy = [ "multi-user.target" ];
> +
> +            inherit environment;
> +
> +            serviceConfig = {
> +              Type = "oneshot";
> +              ReadWritePaths = [ "/etc/opencloud" ];

The file as generated mostly contains secrets, so it should really not be in the store.
