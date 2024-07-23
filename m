From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Tue, 23 Jul 2024 10:27:24 +0000
Message-ID: <328472.rc1687820287@nixpkgs.nixlore.dev>
In-Reply-To: <328472.patch.fda72ae73b6b@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev> <328472.patch.fda72ae73b6b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#discussion_r1687820287
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/filebeat.nix b/nixos/modules/services/logging/filebeat.nix
> @@ -229,10 +229,11 @@ in
> [...]
> -          ${utils.genJqSecretsReplacementSnippet
> -              cfg.settings
> -              "/var/lib/filebeat/filebeat.yml"
> -           }
> +          ${utils.genConfigOutOfBand {
> +              config = cfg.settings;
> +              configLocation = "/var/lib/filebeat/filebeat.yml";
> +              generator = utils.genConfigOutOfBandFormatAdapter json;

Shouldn't it be `yaml`? I assume the module used `json` due to `genJqSecretsReplacementSnippet`.
