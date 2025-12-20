From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add data dir config for meilisearch
Date: Sat, 20 Dec 2025 19:03:09 +0000
Message-ID: <369216.rc2637278673@nixpkgs.nixlore.dev>
In-Reply-To: <369216.patch.d07257638e51@nixpkgs.nixlore.dev>
References: <369216@nixpkgs.nixlore.dev> <369216.patch.d07257638e51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369216#discussion_r2637278673
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/meilisearch.nix b/nixos/modules/services/search/meilisearch.nix
> @@ -148,26 +157,36 @@ in
> [...]
> +      serviceConfig =
> +        {
> +          ExecStart = "${cfg.package}/bin/meilisearch";
> +          DynamicUser = true;
> +          EnvironmentFile = lib.mkIf (cfg.masterKeyEnvironmentFile != null) cfg.masterKeyEnvironmentFile;
> +        }
> +        // {
> +          ReadWritePaths = lib.mkIf (cfg.dataDir != null) [

`dataDir` can never be null
