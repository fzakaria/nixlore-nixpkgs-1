From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 19:17:07 +0000
Message-ID: <296718.rc1545788284@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1545771441@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1545771441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545788284
X-GitHub-Login: kevincox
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

Sorry. I meant it makes sense to move it into the module. 

> because it's included only if services.mautrix-synapse.enable is active

I would actually just reverse this. You can set the config option by default but it won't matter unless unless synapse is enabled. 

But there may be cases where people have synapse enabled but don't want this added automatically. So it would be nice to have an opt-out flag. (In fact I may use this as I am currently generating he registration myself. Although after the latest changes I can probably move to the automatic setup.)
