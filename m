From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] opencloud: init at 2.3.0
Date: Wed, 21 May 2025 14:56:39 +0000
Message-ID: <404891.rc2100514301@nixpkgs.nixlore.dev>
In-Reply-To: <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
References: <404891@nixpkgs.nixlore.dev> <404891.patch.b504cc1362f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404891#discussion_r2100514301
X-GitHub-Login: dotlambda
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

You're sure writing to that is a good idea? If someone later disables the service the file will be left there.
We could create the file in a separate derivation and then use `environment.etc`.
