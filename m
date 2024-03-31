From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 18:44:36 +0000
Message-ID: <296718.rc1545771441@nixpkgs.nixlore.dev>
In-Reply-To: <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.patch.5effc7956aca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545771441
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/matrix/mautrix-meta-sqlite.nix b/nixos/tests/matrix/mautrix-meta-sqlite.nix
> @@ -0,0 +1,142 @@
> [...]
> +    nodes = {
> +      server = { config, pkgs, ... }: {
> +        services.matrix-synapse = {
> +          enable = true;
> +          settings = {
> +            database.name = "sqlite3";
> +            app_service_config_files = [
> +              config.services.mautrix-meta.instances.facebook.registrationFile

Should the registration files be added automatically by the bridge configuration? Since also synapse is made to start only after the registration automatically, it would make sense.
