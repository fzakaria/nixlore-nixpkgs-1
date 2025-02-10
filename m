From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stalwart-mail: support adding secrets
Date: Mon, 10 Feb 2025 09:49:09 +0000
Message-ID: <380588.rc1948737608@nixpkgs.nixlore.dev>
In-Reply-To: <380588.rc1948147447@nixpkgs.nixlore.dev>
References: <380588@nixpkgs.nixlore.dev> <380588.rc1948147447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380588#discussion_r1948737608
X-GitHub-Login: onny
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

Thank you! Interesting, didn't know this format yet. Changed it but didn't test it yet
