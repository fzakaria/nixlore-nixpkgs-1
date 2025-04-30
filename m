From: "soyouzpanda" <soyouzpanda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/lasuite-docs: init
Date: Wed, 30 Apr 2025 07:50:17 +0000
Message-ID: <401798.rc2068086363@nixpkgs.nixlore.dev>
In-Reply-To: <401798.rc2067589301@nixpkgs.nixlore.dev>
References: <401798@nixpkgs.nixlore.dev> <401798.rc2067589301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401798#discussion_r2068086363
X-GitHub-Login: soyouzpanda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/lasuite-docs.nix b/nixos/modules/services/web-apps/lasuite-docs.nix
> @@ -0,0 +1,576 @@
> [...]
> +          {
> +            COLLABORATION_LOGGING = true;
> +          }
> +        '';
> +        description = ''
> +          Configuration options of collaboration server.
> +
> +          See https://github.com/suitenumerique/docs/blob/v${cfg.collaborationServer.package.version}/docs/env.md

I don't think there's such a configuration, but environment variables used by the collaboration server (https://github.com/suitenumerique/docs/blob/main/src/frontend/servers/y-provider/src/env.ts) are in the list of environment variables used by the backend server (except for `PORT`).

Moreover, I don't think we can bind a unix socket for now.
