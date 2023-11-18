From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Bitwarden directory connector: init
Date: Sat, 18 Nov 2023 05:46:37 +0000
Message-ID: <265783.rc1398101498@nixpkgs.nixlore.dev>
In-Reply-To: <265783.r1738247371@nixpkgs.nixlore.dev>
References: <265783@nixpkgs.nixlore.dev> <265783.r1738247371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265783#discussion_r1398101498
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/bitwarden-directory-connector.nix b/nixos/modules/services/security/bitwarden-directory-connector.nix
> @@ -0,0 +1,327 @@
> [...]
> +  cfg = config.services.bitwarden_directory_connector;
> +
> +  ldap_data = builtins.toJSON cfg.ldap;
> +  sync_data = builtins.toJSON cfg.sync;
> +in {
> +  imports = [];
> +
> +  options.services.bitwarden_directory_connector = {

Underscores in nixos option names are very rare, usually only existing at leaf options. camelCase is the norm, and dashes are sometimes used, particularly in the names of programs and services, but underscores don't fit in. I'd use dashes here, I think.
