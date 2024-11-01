From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] agorakit: init at 1.9.2
Date: Fri, 01 Nov 2024 17:55:54 +0000
Message-ID: <345014.rc1826130361@nixpkgs.nixlore.dev>
In-Reply-To: <345014.patch.560b235130d7@nixpkgs.nixlore.dev>
References: <345014@nixpkgs.nixlore.dev> <345014.patch.560b235130d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345014#discussion_r1826130361
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
> @@ -0,0 +1,482 @@
> [...]
> +    sudo() {
> +      if [[ "$USER" != ${user} ]]; then
> +        exec /run/wrappers/bin/sudo -u ${user} "$@"
> +      else
> +        exec "$@"
> +      fi
> +    }
> +    sudo ${pkgs.php}/bin/php artisan "$@"

```suggestion
    sudo ${lib.getExe pkgs.php} artisan "$@"
```
