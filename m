From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Fri, 18 Apr 2025 22:48:48 +0000
Message-ID: <399627.rc2051216725@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2051156499@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2051156499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2051216725
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/lk-jwt-service.nix b/nixos/modules/services/matrix/lk-jwt-service.nix
> @@ -0,0 +1,87 @@
> [...]
> +    };
> +
> +    keyFile = lib.mkOption {
> +      type = lib.types.path;
> +      description = ''
> +        Path to your LiveKit key file, with syntax `APIkey: secret`.
> +        For more information, see <https://github.com/element-hq/lk-jwt-service#configuration>.
> +      '';

Since lk-jwt-service will most likely be deployed next to livekit often, we could do something like

```nix
  default = config.services.livekit.keyFile;
  defaultText = literalExpression "config.services.livekit.keyFile";
```
