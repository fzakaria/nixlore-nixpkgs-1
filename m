From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/librechat: init module
Date: Sun, 01 Jun 2025 17:30:34 +0000
Message-ID: <412668.rc2119366847@nixpkgs.nixlore.dev>
In-Reply-To: <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
References: <412668@nixpkgs.nixlore.dev> <412668.patch.d7fa95990fd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412668#discussion_r2119366847
X-GitHub-Login: pluiedev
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

This doesn't look ideal. For vital configuration options like these we should offer a top level option with type `lib.types.port`
