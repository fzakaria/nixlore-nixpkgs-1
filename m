From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-alertmanager: init module
Date: Mon, 03 Feb 2025 00:57:05 +0000
Message-ID: <378966.rc1938642236@nixpkgs.nixlore.dev>
In-Reply-To: <378966.patch.ce90b7889c4a@nixpkgs.nixlore.dev>
References: <378966@nixpkgs.nixlore.dev> <378966.patch.ce90b7889c4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378966#discussion_r1938642236
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-alertmanager.nix b/nixos/modules/services/matrix/matrix-alertmanager.nix
> @@ -0,0 +1,71 @@
> [...]
> +      };
> +      environment = {
> +        APP_PORT = toString cfg.port;
> +        APP_ALERTMANAGER_SECRET = fileContents cfg.secretFile;
> +        MATRIX_HOMESERVER_URL = cfg.homeserverUrl;
> +        MATRIX_ROOMS = "${cfg.matrixRooms}";
> +        MATRIX_TOKEN = fileContents cfg.tokenFile;
> +        MATRIX_USER = "${cfg.matrixUser}";

nit: unnecessary string interpolation?
