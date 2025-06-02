From: "rrvsh" <rrvsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Mon, 02 Jun 2025 08:49:41 +0000
Message-ID: <412668.rc2120472021@nixpkgs.nixlore.dev>
In-Reply-To: <412668.rc2119366847@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.rc2119366847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2120472021
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/librechat.nix b/nixos/modules/services/web-apps/librechat.nix
> @@ -0,0 +1,149 @@
> [...]
> +  exportAll = vars: lib.concatStringsSep "\n" (lib.mapAttrsToList export vars);
> +  exportCredentials = n: _: ''export ${n}="$(${pkgs.systemd}/bin/systemd-creds cat ${n}_FILE)"'';
> +  exportAllCredentials = vars: lib.concatStringsSep "\n" (lib.mapAttrsToList exportCredentials vars);
> +  transformCredential = n: v: "${n}_FILE:${v}";
> +  getLoadCredentialList = lib.mapAttrsToList transformCredential cfg.credentials;
> +  allowedPorts = lib.optionals cfg.openFirewall (
> +    if cfg.env ? PORT then [ cfg.env.port ] else [ 3080 ]
> +  );

I did it this way originally because that's how the app defines its port - through the PORT environment variable. Good point on it being more common to see a top level port option though - I've added it along with an assertion if both cfg.port and cfg.env.PORT are set to different values.
