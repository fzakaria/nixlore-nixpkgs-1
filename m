From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sun, 08 Jun 2025 09:57:45 +0000
Message-ID: <412668.rc2134587620@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2134587620
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,159 @@
> [...]
> +    networking.firewall.allowedTCPPorts = lib.optional cfg.openFirewall cfg.port;
> +    systemd.tmpfiles.settings."10-librechat"."${cfg.logDir}".d = {
> +      mode = "0755";
> +      inherit (cfg) user group;
> +    };
> +    systemd.services.librechat = {
> +      wantedBy = [ "multi-user.target" ];
> +      after = [ "tmpfiles.target" ];

This is missing MongoDB and Meilisearch.

Edit: Of course, that would only be the case if a local instances of both are used. As we currently don't have dedicated database settings in the module, that would be harder to determine (as the `MONGO_URI` would most likely be set as a secret instead of cleartext if MongoDB is setup with authentication; at least that is the case in my setup).
