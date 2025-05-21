From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/kanidm: bind ca-bundle to validate url on provisioning
Date: Wed, 21 May 2025 06:33:48 +0000
Message-ID: <409184.rc2099468265@nixpkgs.nixlore.dev>
In-Reply-To: <409184.patch.a73ba5c93a5a@nixpkgs.nixlore.dev>
References: <409184@nixpkgs.nixlore.dev> <409184.patch.a73ba5c93a5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409184#discussion_r2099468265
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/kanidm.nix b/nixos/modules/services/security/kanidm.nix
> @@ -881,7 +881,14 @@ in
> [...]
>            // {
> -            BindReadOnlyPaths = mergePaths (defaultServiceConfig.BindReadOnlyPaths ++ secretDirectories);
> +            BindReadOnlyPaths = mergePaths (
> +              defaultServiceConfig.BindReadOnlyPaths
> +              ++ secretDirectories
> +              ++ (lib.optionals (cfg.provision.enable && !cfg.provision.acceptInvalidCerts) [
> +                "/etc/ssl"
> +                "/etc/static/ssl"

Makes sense!
I think we should prefix the paths with `-` (`"-/etc/ssl"`) like it’s done for `kanidm-unixd`.
LGTM apart from that
