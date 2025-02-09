From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: support adding secrets
Date: Sun, 09 Feb 2025 16:47:04 +0000
Message-ID: <380588.rc1948147447@nixpkgs.nixlore.dev>
In-Reply-To: <380588.patch.f6f3d482cba2@nixpkgs.nixlore.dev>
References: <380588@nixpkgs.nixlore.dev> <380588.patch.f6f3d482cba2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380588#discussion_r1948147447
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart-mail.nix b/nixos/modules/services/mail/stalwart-mail.nix
> @@ -53,6 +53,16 @@ in
> [...]
>      };
> +
> +    secrets = lib.mkOption {
> +      type = with lib.types; listOf path;
> +      description = ''
> +        A list of files containing the various secrets. Should be in the format
> +        expected by systemd's `EnvironmentFile` directory. Secrets can be
> +        referenced in the format `{env:VAR}`.

Since stalwart mail also supports a `%{file:/path/to/file}%` macro to load values (the `%` signs should also be needed for env macros btw), I'd be happier if we could switch to a `LoadCredentials` based setup. That allows us both to automatically document which variables were declared and also let's the service manager to load the credentials for us so they can be owned solely by root.

So basically `type = attrsOf path` and a `LoadCredential = mapAttrsToList (n: v: "${n}:${v}") cfg.secrets`. This can then be accessed via `%{file:/run/credentials/stalwart-mail.service/VAR_NAME}%` (not sure if stalwart mail supports nested macros for `%{file:%{env:CREDENTIALS_DIRECTORY}%/VAR_NAME}%`.
