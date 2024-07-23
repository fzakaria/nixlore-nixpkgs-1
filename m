From: "ibizaman" <ibizaman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add function to generate a config file with out of band values
Date: Tue, 23 Jul 2024 17:39:47 +0000
Message-ID: <328472.rc1688460847@nixpkgs.nixlore.dev>
In-Reply-To: <328472.rc1687820287@nixpkgs.nixlore.dev>
References: <328472@nixpkgs.nixlore.dev> <328472.rc1687820287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328472#discussion_r1688460847
X-GitHub-Login: ibizaman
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

You know what, I tried YAML at first but it failed. It's because of the private key, it includes newlines. So with YAML, the newlines was creating a syntax error because the indentation was not respected. With JSON, the syntax is valid even with newlines because it includes opening and closing quotes. And anyway, JSON is a subset of YAML afterall.

That being said, another solution would be to enhance the `replaceSecret.py` script to have it replace "real" newlines with `\n`. That would be fully backwards compatible. I didn't do it because I don't want the replaceSecret.py script to have one argument per use case but could if you'd think that's better.
