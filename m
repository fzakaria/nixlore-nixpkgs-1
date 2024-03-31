From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 19:05:32 +0000
Message-ID: <296718.rc1545786783@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1545771441@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1545771441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545786783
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

I am not sure I understand what you mean. This is from test, I am asking if to move into the module. Disable/enable for localhost is kind of automatic for the synapse wants etc., because it's included only if `services.mautrix-synapse.enable` is active
