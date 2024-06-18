From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] authelia: 4.37.5 -> 4.38.9
Date: Tue, 18 Jun 2024 00:34:42 +0000
Message-ID: <299309.rc1643581518@nixpkgs.nixlore.dev>
In-Reply-To: <299309.patch.4f81a570b282@nixpkgs.nixlore.dev>
References: <299309@nixpkgs.nixlore.dev> <299309.patch.4f81a570b282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299309#discussion_r1643581518
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/authelia.nix b/nixos/modules/services/security/authelia.nix
> @@ -379,6 +363,28 @@ in
> [...]
> +              The options `services.authelia.${name}.settings.server.host' and `services.authelia.${name}.settings.server.port'
> +              have been replaced with `services.authelia.${name}.settings.server.address'.
> +            '';
> +          }
> +          {
> +            assertion = !(instance.secrets ? oidcIssuerPrivateKeyFile);
> +            message = ''
> +              The option `services.authelia.${name}.secrets.oidcIssuerPrivateKeyFile' has been removed.

Right now, this is throwing a way more confusing error message:
```error: The option `services.authelia.instances.<name>.secrets.oidcIssuerPrivateKeyFile' does not exist. Definition values:```
If we cannot use the deprecation facilities, we'll still have to leave the option in, in order for the user to ever see this assertion message.
