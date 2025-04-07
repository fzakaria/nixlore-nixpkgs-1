From: "qbisi" <qbisi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/alist: init
Date: Mon, 07 Apr 2025 07:36:16 +0000
Message-ID: <355716.rc2030629479@nixpkgs.nixlore.dev>
In-Reply-To: <355716.patch.662685a42111@nixpkgs.nixlore.dev>
References: <355716@nixpkgs.nixlore.dev> <355716.patch.662685a42111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355716#discussion_r2030629479
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/alist.nix b/nixos/modules/services/web-apps/alist.nix
> @@ -0,0 +1,262 @@
> [...]
> +
> +    systemd.services.alist = {
> +      after = [ "network.target" ];
> +      wantedBy = [ "multi-user.target" ];
> +      # If mutableConfig is true, overwrite the contents of cfg.settings to the existing configuration
> +      preStart =
> +        utils.genJqSecretsReplacementSnippet cfg.settings "/run/alist/new"
> +        + lib.optionalString cfg.mutableConfig ''

cfg.settings -> builtins.removeAttrs cfg.settings  ["jwt_secret"]    if  jwt_secret == null
