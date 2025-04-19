From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/livekit: init, nixos/lk-jwt-service: init
Date: Sat, 19 Apr 2025 00:51:21 +0000
Message-ID: <399627.rc2051294836@nixpkgs.nixlore.dev>
In-Reply-To: <399627.rc2051156499@nixpkgs.nixlore.dev>
References: <399627@nixpkgs.nixlore.dev> <399627.rc2051156499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399627#discussion_r2051294836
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

No strong opinions, we can also not make that assumption and leave it like that.

But I do want better documentation for the key setup, this is confusing at best.
```suggestion
      description = ''
        Path to a file containing the credential mapping (`<keyname>: <secret>`) to access LiveKit.
        
        Example:
        ```
        lk-jwt-service: CorrectHorseBatteryStaple
        ```       
        
        For more information, see <https://github.com/element-hq/lk-jwt-service#configuration>.
      '';
```
