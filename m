From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-authentication-service: init
Date: Sat, 30 Aug 2025 16:05:43 +0000
Message-ID: <387274.rc2312003637@nixpkgs.nixlore.dev>
In-Reply-To: <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
References: <387274@nixpkgs.nixlore.dev> <387274.patch.c3fcdfde109b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387274#discussion_r2312003637
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/matrix-authentication-service.nix b/nixos/modules/services/matrix/matrix-authentication-service.nix
> @@ -0,0 +1,435 @@
> [...]
> +      description = ''
> +        Whether to enable and configure `services.postgres` to ensure that the database user `matrix-authentication-service`
> +        and the database `matrix-authentication-service` exist.
> +      '';
> +    };
> +
> +    extraConfigFiles = mkOption {
> +      type = types.listOf types.path;

First of all, `types.path` is a bad choice here since it makes it very easy to copy paths into the store by accident. At the very least we should be using `pathWith` with the correct settings.

That being said, I'd prefer to have this `types.str` actually: that way I can do

```nix
{
  services.matrix-authentication-service.extraConfigFiles = ["\${CREDENTIALS_DIRECTORY}/foo" "\${CREDENTIALS_DIRECTORY}/bar"];
  systemd.services.matrix-authentication-service.serviceConfig.LoadCredential = [
    "foo:/path/to/foo" "bar:/path/to/bar"
  ];
}
```
