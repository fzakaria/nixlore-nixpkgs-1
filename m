From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-meta: init at 0.2.0
Date: Sun, 31 Mar 2024 18:53:56 +0000
Message-ID: <296718.rc1545781231@nixpkgs.nixlore.dev>
In-Reply-To: <296718.rc1545771441@nixpkgs.nixlore.dev>
References: <296718@nixpkgs.nixlore.dev> <296718.rc1545771441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296718#discussion_r1545781231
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

I think this is fine, but it would probably make sense to have a disable flag. Since all of the defaults are for localhost anyways and there is no good way to manage this cross-host I think enabling it by default makes sense.
