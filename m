From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] navidrome: introduce plugin infrastructure
Date: Thu, 30 Apr 2026 13:15:18 +0000
Message-ID: <424464.rc3168174506@nixpkgs.nixlore.dev>
In-Reply-To: <424464.rc3165452291@nixpkgs.nixlore.dev>
References: <424464@nixpkgs.nixlore.dev> <424464.rc3165452291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424464#discussion_r3168174506
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/audio/navidrome.nix b/nixos/modules/services/audio/navidrome.nix
> @@ -51,6 +87,21 @@ in
> [...]
> +                description = "Enable plugins in navidrome (auto-enable if plugins array has plugins)";
> +              };
> +              Folder = mkOption {
> +                default = "${cfg.finalPackage}/share/plugins";
> +                description = "The folder containing navidrome plugins.";
> +                readOnly = true;
> +                type = str;
> +                defaultText = literalExpression ''$${config.services.navidrome.finalPackage}/share/plugins"'';

Updated the string interpolation but skipped the `opts` interpolation as I understood from your suggestion that was a good to know but maybe not the right thing here. Thanks!
